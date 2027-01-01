import 'package:shared_preferences/shared_preferences.dart';
import '../helpers/constants.dart';

class TokenSessionPrefs {
  static const String _sessionRememberedKey = 'session_remembered';

  final Future<SharedPreferences> Function() _prefsProvider;
  SharedPreferences? _prefs;

  TokenSessionPrefs(this._prefsProvider);

  Future<SharedPreferences> ensurePrefs() async =>
      _prefs ??= await _prefsProvider();

  Future<void> markSessionAsRemembered() async =>
      (await ensurePrefs()).setBool(_sessionRememberedKey, true);

  Future<void> markSessionAsTemporary() async =>
      (await ensurePrefs()).setBool(_sessionRememberedKey, false);

  Future<bool> isSessionRemembered() async =>
      (await ensurePrefs()).getBool(_sessionRememberedKey) ?? true;

  Future<void> clearSessionFlag() async =>
      (await ensurePrefs()).remove(_sessionRememberedKey);

  Future<void> saveUserRole(int role) async =>
      (await ensurePrefs()).setInt(Constants.userRoleKey, role);

  Future<int?> getUserRole() async =>
      (await ensurePrefs()).getInt(Constants.userRoleKey);

  Future<void> clearUserRole() async =>
      (await ensurePrefs()).remove(Constants.userRoleKey);

  Future<String?> getSavedEmail() async =>
      (await ensurePrefs()).getString(Constants.savedEmailKey);

  Future<void> saveEmail(String email) async =>
      (await ensurePrefs()).setString(Constants.savedEmailKey, email);

  Future<void> clearSavedEmail() async =>
      (await ensurePrefs()).remove(Constants.savedEmailKey);
}
