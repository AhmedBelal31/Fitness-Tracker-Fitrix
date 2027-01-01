import 'dart:convert';

import 'package:fitrix/core/helpers/constants.dart';
import 'package:fitrix/core/networking/secure_token_store.dart';
import 'package:fitrix/core/networking/token_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _InMemorySecureStore implements SecureTokenStore {
  final Map<String, String> values = {};

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async => values[key] = value;

  @override
  Future<void> delete(String key) async => values.remove(key);
}

String _fakeJwt(Map<String, dynamic> payload) {
  String encode(Map<String, dynamic> map) =>
      base64Url.encode(utf8.encode(jsonEncode(map))).replaceAll('=', '');
  return '${encode({'alg': 'HS256'})}.${encode(payload)}.sig';
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('TokenManager', () {
    test('stores tokens only in secure store, not SharedPreferences', () async {
      SharedPreferences.setMockInitialValues({});
      final secureStore = _InMemorySecureStore();
      final manager = TokenManager(secureStore: secureStore);

      await manager.saveTokens(
        accessToken: 'access-123',
        refreshToken: 'refresh-456',
        expiresOnUtc: DateTime.utc(2027, 1, 1),
        userId: 'u-1',
      );

      final prefs = await SharedPreferences.getInstance();
      expect(secureStore.values[Constants.accessTokenKey], 'access-123');
      expect(secureStore.values[Constants.refreshTokenKey], 'refresh-456');
      expect(prefs.getString(Constants.accessTokenKey), isNull);
      expect(prefs.getString(Constants.refreshTokenKey), isNull);
      expect(await manager.getUserId(), 'u-1');
    });

    test('migrates legacy plaintext tokens from SharedPreferences', () async {
      SharedPreferences.setMockInitialValues({
        Constants.accessTokenKey: 'legacy-access',
        Constants.refreshTokenKey: 'legacy-refresh',
      });
      final secureStore = _InMemorySecureStore();
      final manager = TokenManager(secureStore: secureStore);

      expect(await manager.getAccessToken(), 'legacy-access');
      expect(await manager.getRefreshToken(), 'legacy-refresh');

      final prefs = await SharedPreferences.getInstance();
      expect(secureStore.values[Constants.accessTokenKey], 'legacy-access');
      expect(secureStore.values[Constants.refreshTokenKey], 'legacy-refresh');
      expect(prefs.getString(Constants.accessTokenKey), isNull);
      expect(prefs.getString(Constants.refreshTokenKey), isNull);
    });

    test(
      'clearTokens wipes secure store, prefs, role, and session flag',
      () async {
        SharedPreferences.setMockInitialValues({});
        final secureStore = _InMemorySecureStore();
        final manager = TokenManager(secureStore: secureStore);

        await manager.saveTokens(
          accessToken: 'a',
          refreshToken: 'r',
          expiresOnUtc: DateTime.utc(2027, 1, 1),
          userId: 'u-1',
        );
        await manager.saveUserRole(1);
        await manager.markSessionAsTemporary();

        await manager.clearTokens();

        expect(await manager.getAccessToken(), isNull);
        expect(await manager.getRefreshToken(), isNull);
        expect(await manager.getTokenExpiry(), isNull);
        expect(await manager.getUserId(), isNull);
        expect(await manager.getUserRole(), isNull);
        expect(await manager.isSessionRemembered(), isTrue);
      },
    );

    test(
      'isTokenExpired respects 5-minute buffer and missing expiry',
      () async {
        SharedPreferences.setMockInitialValues({});
        final now = DateTime.utc(2026, 12, 31, 12, 0);
        final manager = TokenManager(
          secureStore: _InMemorySecureStore(),
          nowProvider: () async => now,
        );

        expect(await manager.isTokenExpired(), isTrue);

        await manager.saveTokens(
          accessToken: 'a',
          refreshToken: 'r',
          expiresOnUtc: now.add(const Duration(minutes: 4)),
        );
        expect(await manager.isTokenExpired(), isTrue);

        await manager.saveTokens(
          accessToken: 'a',
          refreshToken: 'r',
          expiresOnUtc: now.add(const Duration(minutes: 10)),
        );
        expect(await manager.isTokenExpired(), isFalse);
      },
    );

    test(
      'getUserIdFromToken parses sub claim and rejects malformed JWT',
      () async {
        SharedPreferences.setMockInitialValues({});
        final secureStore = _InMemorySecureStore();
        final manager = TokenManager(secureStore: secureStore);

        await manager.saveTokens(
          accessToken: _fakeJwt({'sub': 'user-42'}),
          refreshToken: 'r',
          expiresOnUtc: DateTime.utc(2027, 1, 1),
        );
        expect(await manager.getUserIdFromToken(), 'user-42');

        await manager.saveTokens(
          accessToken: 'not-a-jwt',
          refreshToken: 'r',
          expiresOnUtc: DateTime.utc(2027, 1, 1),
        );
        expect(await manager.getUserIdFromToken(), isNull);
      },
    );
  });
}
