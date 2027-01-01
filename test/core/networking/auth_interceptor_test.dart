import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fitrix/core/networking/auth_interceptor.dart';
import 'package:fitrix/core/networking/token_manager.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeTokenManager implements TokenManager {
  String? accessToken;
  String? refreshToken;
  bool tokensCleared = false;
  int saveCalls = 0;

  _FakeTokenManager({this.accessToken, this.refreshToken});

  @override
  Future<String?> getAccessToken() async => accessToken;

  @override
  Future<String?> getRefreshToken() async => refreshToken;

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
    required DateTime expiresOnUtc,
    String? userId,
  }) async {
    this.accessToken = accessToken;
    this.refreshToken = refreshToken;
    saveCalls++;
  }

  @override
  Future<void> clearTokens() async {
    accessToken = null;
    refreshToken = null;
    tokensCleared = true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _StubAdapter implements HttpClientAdapter {
  final Future<ResponseBody> Function(RequestOptions options) handler;
  _StubAdapter(this.handler);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) => handler(options);

  @override
  void close({bool force = false}) {}
}

ResponseBody _jsonResponse(Map<String, dynamic> body, int statusCode) {
  return ResponseBody.fromString(
    jsonEncode(body),
    statusCode,
    headers: {
      Headers.contentTypeHeader: ['application/json'],
    },
  );
}

void main() {
  group('AuthInterceptor', () {
    test('skips Authorization header on public auth endpoints', () async {
      final tokenManager = _FakeTokenManager(accessToken: 'tok-1');
      final dio = Dio(BaseOptions(baseUrl: 'https://example.test/api/'));
      String? seenAuth;

      dio.httpClientAdapter = _StubAdapter((options) async {
        seenAuth = options.headers['Authorization'] as String?;
        return _jsonResponse({'ok': true}, 200);
      });
      dio.interceptors.add(AuthInterceptor(dio, tokenManager: tokenManager));

      await dio.post('Auth/login', data: {'email': 'a@b.c'});
      expect(seenAuth, isNull);
    });

    test('attaches Bearer token on authenticated endpoints', () async {
      final tokenManager = _FakeTokenManager(accessToken: 'tok-1');
      final dio = Dio(BaseOptions(baseUrl: 'https://example.test/api/'));
      String? seenAuth;

      dio.httpClientAdapter = _StubAdapter((options) async {
        seenAuth = options.headers['Authorization'] as String?;
        return _jsonResponse({'ok': true}, 200);
      });
      dio.interceptors.add(AuthInterceptor(dio, tokenManager: tokenManager));

      await dio.get('Users/get-profile');
      expect(seenAuth, 'Bearer tok-1');
    });

    test('refreshes token once for concurrent 401 responses', () async {
      final tokenManager = _FakeTokenManager(
        accessToken: 'expired-tok',
        refreshToken: 'refresh-tok',
      );
      int refreshCalls = 0;

      final refreshDio = Dio(BaseOptions(baseUrl: 'https://example.test/api/'));
      refreshDio.httpClientAdapter = _StubAdapter((options) async {
        refreshCalls++;
        await Future<void>.delayed(const Duration(milliseconds: 20));
        return _jsonResponse({
          'accessToken': 'fresh-tok',
          'refreshToken': 'fresh-refresh',
        }, 200);
      });

      final dio = Dio(BaseOptions(baseUrl: 'https://example.test/api/'));
      dio.httpClientAdapter = _StubAdapter((options) async {
        if (options.headers['Authorization'] == 'Bearer fresh-tok') {
          return _jsonResponse({'path': options.path}, 200);
        }
        return _jsonResponse({'message': 'Unauthorized'}, 401);
      });
      dio.interceptors.add(
        AuthInterceptor(
          dio,
          tokenManager: tokenManager,
          refreshDioFactory: () => refreshDio,
        ),
      );

      final responses = await Future.wait([dio.get('one'), dio.get('two')]);

      expect(refreshCalls, 1);
      expect(tokenManager.saveCalls, 1);
      expect(responses[0].statusCode, 200);
      expect(responses[1].statusCode, 200);
    });

    test(
      'does not loop infinitely when retried request still returns 401',
      () async {
        final tokenManager = _FakeTokenManager(
          accessToken: 'expired-tok',
          refreshToken: 'refresh-tok',
        );
        int refreshCalls = 0;

        final refreshDio = Dio(
          BaseOptions(baseUrl: 'https://example.test/api/'),
        );
        refreshDio.httpClientAdapter = _StubAdapter((options) async {
          refreshCalls++;
          return _jsonResponse({
            'accessToken': 'still-bad-tok',
            'refreshToken': 'refresh-2',
          }, 200);
        });

        final dio = Dio(BaseOptions(baseUrl: 'https://example.test/api/'));
        dio.httpClientAdapter = _StubAdapter((options) async {
          return _jsonResponse({'message': 'Unauthorized'}, 401);
        });
        dio.interceptors.add(
          AuthInterceptor(
            dio,
            tokenManager: tokenManager,
            refreshDioFactory: () => refreshDio,
          ),
        );

        await expectLater(dio.get('protected'), throwsA(isA<DioException>()));
        expect(refreshCalls, 1);
      },
    );

    test(
      'refreshes token once for concurrent 401 responses when validateStatus allows 4xx',
      () async {
        final tokenManager = _FakeTokenManager(
          accessToken: 'expired-tok',
          refreshToken: 'refresh-tok',
        );
        int refreshCalls = 0;

        final refreshDio = Dio(
          BaseOptions(baseUrl: 'https://example.test/api/'),
        );
        refreshDio.httpClientAdapter = _StubAdapter((options) async {
          refreshCalls++;
          await Future<void>.delayed(const Duration(milliseconds: 20));
          return _jsonResponse({
            'accessToken': 'fresh-tok',
            'refreshToken': 'fresh-refresh',
          }, 200);
        });

        final dio = Dio(
          BaseOptions(
            baseUrl: 'https://example.test/api/',
            validateStatus: (status) => status != null && status < 500,
          ),
        );
        dio.httpClientAdapter = _StubAdapter((options) async {
          if (options.headers['Authorization'] == 'Bearer fresh-tok') {
            return _jsonResponse({'path': options.path}, 200);
          }
          return _jsonResponse({'message': 'Unauthorized'}, 401);
        });
        dio.interceptors.add(
          AuthInterceptor(
            dio,
            tokenManager: tokenManager,
            refreshDioFactory: () => refreshDio,
          ),
        );

        final responses = await Future.wait([dio.get('one'), dio.get('two')]);

        expect(refreshCalls, 1);
        expect(tokenManager.saveCalls, 1);
        expect(responses[0].statusCode, 200);
        expect(responses[1].statusCode, 200);
      },
    );

    test(
      'returns 401 without looping when retried response is still 401 under validateStatus < 500',
      () async {
        final tokenManager = _FakeTokenManager(
          accessToken: 'expired-tok',
          refreshToken: 'refresh-tok',
        );
        int refreshCalls = 0;

        final refreshDio = Dio(
          BaseOptions(baseUrl: 'https://example.test/api/'),
        );
        refreshDio.httpClientAdapter = _StubAdapter((options) async {
          refreshCalls++;
          return _jsonResponse({
            'accessToken': 'still-bad-tok',
            'refreshToken': 'refresh-2',
          }, 200);
        });

        final dio = Dio(
          BaseOptions(
            baseUrl: 'https://example.test/api/',
            validateStatus: (status) => status != null && status < 500,
          ),
        );
        dio.httpClientAdapter = _StubAdapter((options) async {
          return _jsonResponse({'message': 'Unauthorized'}, 401);
        });
        dio.interceptors.add(
          AuthInterceptor(
            dio,
            tokenManager: tokenManager,
            refreshDioFactory: () => refreshDio,
          ),
        );

        final response = await dio.get('protected');

        expect(response.statusCode, 401);
        expect(refreshCalls, 1);
      },
    );
  });
}
