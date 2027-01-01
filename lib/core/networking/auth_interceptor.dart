import 'dart:async';
import 'package:dio/dio.dart';
import '../common_ui/widgets/app_logger.dart';
import 'api_constants.dart';
import 'token_manager.dart';

class AuthInterceptor extends Interceptor {
  static const String _retriedExtraKey = '_authRetried';
  static const Duration _defaultTimeout = Duration(seconds: 30);

  final Dio _dio;
  final TokenManager _tokenManager;
  final Dio Function() _refreshDioFactory;
  Completer<String?>? _refreshCompleter;

  AuthInterceptor(
    this._dio, {
    TokenManager? tokenManager,
    Dio Function()? refreshDioFactory,
  }) : _tokenManager = tokenManager ?? TokenManager.instance,
       _refreshDioFactory = refreshDioFactory ?? _defaultRefreshDio;

  static Dio _defaultRefreshDio() => Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.apiBaseUrl,
      connectTimeout: _defaultTimeout,
      receiveTimeout: _defaultTimeout,
      headers: const {'Content-Type': 'application/json'},
    ),
  );

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      if (_shouldSkipAuth(options.path)) return handler.next(options);
      final token = await _tokenManager.getAccessToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    } catch (e, stack) {
      AppLogger.e('AuthInterceptor onRequest', error: e, stackTrace: stack);
    }
    return handler.next(options);
  }

  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    if (response.statusCode != 401 ||
        _shouldSkipAuth(response.requestOptions.path) ||
        response.requestOptions.extra[_retriedExtraKey] == true) {
      return handler.next(response);
    }

    final newToken = await _getOrRefreshAccessToken();
    if (newToken == null || newToken.isEmpty) {
      return handler.next(response);
    }

    try {
      final retryOptions = response.requestOptions
        ..headers['Authorization'] = 'Bearer $newToken'
        ..extra[_retriedExtraKey] = true;
      return handler.resolve(await _dio.fetch(retryOptions));
    } catch (_) {
      return handler.next(response);
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401 ||
        _shouldSkipAuth(err.requestOptions.path) ||
        err.requestOptions.extra[_retriedExtraKey] == true) {
      return handler.next(err);
    }

    final newToken = await _getOrRefreshAccessToken();
    if (newToken == null || newToken.isEmpty) return handler.next(err);

    try {
      final retryOptions = err.requestOptions
        ..headers['Authorization'] = 'Bearer $newToken'
        ..extra[_retriedExtraKey] = true;
      return handler.resolve(await _dio.fetch(retryOptions));
    } catch (_) {
      return handler.next(err);
    }
  }

  Future<String?> _getOrRefreshAccessToken() async {
    final activeCompleter = _refreshCompleter;
    if (activeCompleter != null) return activeCompleter.future;

    final completer = Completer<String?>();
    _refreshCompleter = completer;

    String? newToken;
    try {
      newToken = await _performTokenRefresh();
    } catch (e, stack) {
      AppLogger.e('AuthInterceptor refresh', error: e, stackTrace: stack);
      await _tokenManager.clearTokens();
    } finally {
      _refreshCompleter = null;
      completer.complete(newToken);
    }
    return newToken;
  }

  Future<String?> _performTokenRefresh() async {
    final refreshToken = await _tokenManager.getRefreshToken();
    final expiredToken = await _tokenManager.getAccessToken();
    if (refreshToken == null ||
        refreshToken.isEmpty ||
        expiredToken == null ||
        expiredToken.isEmpty) {
      await _tokenManager.clearTokens();
      return null;
    }

    final response = await _refreshDioFactory().post(
      ApiEndpoints.refreshToken,
      data: {'refreshToken': refreshToken, 'expiredAccessToken': expiredToken},
    );
    if (response.statusCode != 200 || response.data is! Map<String, dynamic>) {
      await _tokenManager.clearTokens();
      return null;
    }

    final data = response.data as Map<String, dynamic>;
    final newAccessToken = data['accessToken'] ?? data['access_token'];
    if (newAccessToken is! String || newAccessToken.isEmpty) {
      await _tokenManager.clearTokens();
      return null;
    }

    final newRefreshToken = data['refreshToken'] ?? data['refresh_token'];
    final expiresRaw = data['expiresOnUtc'];
    final fallbackExpiry = DateTime.now().add(const Duration(hours: 1));
    final expiresOnUtc = expiresRaw is String
        ? (DateTime.tryParse(expiresRaw) ?? fallbackExpiry)
        : fallbackExpiry;

    await _tokenManager.saveTokens(
      accessToken: newAccessToken,
      refreshToken: newRefreshToken is String ? newRefreshToken : refreshToken,
      expiresOnUtc: expiresOnUtc,
    );
    return newAccessToken;
  }

  bool _shouldSkipAuth(String path) {
    final normalized = path.toLowerCase();
    return normalized.contains('auth/login') ||
        normalized.contains('auth/register') ||
        normalized.contains('auth/refresh-token') ||
        normalized.contains('auth/forgot-password');
  }
}
