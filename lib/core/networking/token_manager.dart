import 'dart:convert';
import 'package:ntp/ntp.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../common_ui/widgets/app_logger.dart';
import '../helpers/constants.dart';
import 'secure_token_store.dart';
import 'token_session_prefs.dart';

class TokenManager {
  static const Duration _expiryBuffer = Duration(minutes: 5);

  static TokenManager? _instance;
  final SecureTokenStore _secureStore;
  final TokenSessionPrefs _sessionPrefs;
  final Future<DateTime> Function() _nowProvider;

  TokenManager({
    SecureTokenStore? secureStore,
    Future<SharedPreferences> Function()? prefsProvider,
    Future<DateTime> Function()? nowProvider,
  }) : _secureStore = secureStore ?? const FlutterSecureTokenStore(),
       _sessionPrefs = TokenSessionPrefs(
         prefsProvider ?? SharedPreferences.getInstance,
       ),
       _nowProvider = nowProvider ?? _fetchUtcNow;

  static TokenManager get instance => _instance ??= TokenManager();

  static Future<DateTime> _fetchUtcNow() async {
    try {
      return (await NTP.now()).toUtc();
    } catch (_) {
      return DateTime.now().toUtc();
    }
  }

  Future<void> init() => _sessionPrefs.ensurePrefs();

  Future<void> markSessionAsRemembered() =>
      _sessionPrefs.markSessionAsRemembered();
  Future<void> markSessionAsTemporary() =>
      _sessionPrefs.markSessionAsTemporary();
  Future<bool> isSessionRemembered() => _sessionPrefs.isSessionRemembered();
  Future<void> clearSessionFlag() => _sessionPrefs.clearSessionFlag();

  Future<void> saveUserRole(int role) => _sessionPrefs.saveUserRole(role);
  Future<int?> getUserRole() => _sessionPrefs.getUserRole();
  Future<bool> get isUser async => (await getUserRole()) == Constants.userRole;
  Future<bool> get isTrainer async =>
      (await getUserRole()) == Constants.trainerRole;
  Future<void> clearUserRole() => _sessionPrefs.clearUserRole();

  Future<String?> getSavedEmail() => _sessionPrefs.getSavedEmail();
  Future<void> saveEmail(String email) => _sessionPrefs.saveEmail(email);
  Future<void> clearSavedEmail() => _sessionPrefs.clearSavedEmail();

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
    required DateTime expiresOnUtc,
    String? userId,
  }) async {
    final prefs = await _sessionPrefs.ensurePrefs();
    try {
      await _secureStore.write(Constants.accessTokenKey, accessToken);
      await _secureStore.write(Constants.refreshTokenKey, refreshToken);
      await prefs.remove(Constants.accessTokenKey);
      await prefs.remove(Constants.refreshTokenKey);
      await prefs.setString(
        Constants.tokenExpiryKey,
        expiresOnUtc.toIso8601String(),
      );
      if (userId != null) await prefs.setString(Constants.userIdKey, userId);
    } catch (e, stack) {
      AppLogger.e(
        'TokenManager saveTokens failed',
        error: e,
        stackTrace: stack,
      );
    }
  }

  Future<String?> _readWithMigration(String key) async {
    final secureValue = await _secureStore.read(key);
    if (secureValue != null && secureValue.isNotEmpty) return secureValue;
    final prefs = await _sessionPrefs.ensurePrefs();
    final legacyValue = prefs.getString(key);
    if (legacyValue == null || legacyValue.isEmpty) return null;
    await _secureStore.write(key, legacyValue);
    await prefs.remove(key);
    return legacyValue;
  }

  Future<String?> getAccessToken() =>
      _readWithMigration(Constants.accessTokenKey);
  Future<String?> getRefreshToken() =>
      _readWithMigration(Constants.refreshTokenKey);

  Future<DateTime?> getTokenExpiry() async {
    final expiryStr = (await _sessionPrefs.ensurePrefs()).getString(
      Constants.tokenExpiryKey,
    );
    return expiryStr == null ? null : DateTime.tryParse(expiryStr);
  }

  Future<bool> isTokenExpired() async {
    final expiry = await getTokenExpiry();
    if (expiry == null) return true;
    final now = await _nowProvider();
    return now.isAfter(expiry.subtract(_expiryBuffer));
  }

  Future<String?> getUserId() async =>
      (await _sessionPrefs.ensurePrefs()).getString(Constants.userIdKey);

  Future<String?> getUserIdFromToken() async {
    try {
      final token = await getAccessToken();
      if (token == null) return null;
      final parts = token.split('.');
      if (parts.length != 3) return null;
      final normalized = base64Url.normalize(parts[1]);
      final payload = json.decode(utf8.decode(base64Url.decode(normalized)));
      return payload is Map<String, dynamic> ? payload['sub'] as String? : null;
    } catch (_) {
      return null;
    }
  }

  Future<bool> get hasToken async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }

  Future<void> clearTokens() async {
    final prefs = await _sessionPrefs.ensurePrefs();
    try {
      await _secureStore.delete(Constants.accessTokenKey);
      await _secureStore.delete(Constants.refreshTokenKey);
      await prefs.remove(Constants.accessTokenKey);
      await prefs.remove(Constants.refreshTokenKey);
      await prefs.remove(Constants.tokenExpiryKey);
      await prefs.remove(Constants.userIdKey);
      await clearUserRole();
      await clearSessionFlag();
    } catch (e, stack) {
      AppLogger.e(
        'TokenManager clearTokens failed',
        error: e,
        stackTrace: stack,
      );
    }
  }

  Future<void> clearAll() async {
    await clearTokens();
    await clearSavedEmail();
  }

  Future<void> debugPrintAll() async {
    final hasAccess = (await getAccessToken()) != null;
    final hasRefresh = (await getRefreshToken()) != null;
    AppLogger.d('TokenManager state: access=$hasAccess, refresh=$hasRefresh');
  }
}
