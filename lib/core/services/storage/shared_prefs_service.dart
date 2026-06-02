import 'package:flutter_drift_db/core/services/storage/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsService implements LocalStorageService {
  final SharedPreferences _prefs;

  SharedPrefsService(this._prefs);

  static Future<SharedPrefsService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return SharedPrefsService(prefs);
  }

  // Private keys
  static const _keyLoggedInUserId = 'logged_in_user_id';
  static const _keyAppTheme = 'app_theme';
  static const _keyAppLanguage = 'app_language';
  static const _keyActiveUserName = 'active_user_name';
  static const _keyActiveUserId = 'active_user_id';
  static const _keyActiveUserEmail = 'active_user_email';

  // Auth
  @override
  Future<void> saveLoggedInUserId(int id) =>
      _prefs.setInt(_keyLoggedInUserId, id);

  @override
  int? getLoggedInUserId() => _prefs.getInt(_keyLoggedInUserId);

  @override
  Future<void> removeLoggedInUserId() => _prefs.remove(_keyLoggedInUserId);

  @override
  Future<void> saveToken(String name, String token) =>
      _prefs.setString('token_$name', token);

  @override
  String? getToken(String name) => _prefs.getString('token_$name');

  @override
  Future<void> removeToken(String name) => _prefs.remove('token_$name');

  @override
  Future<void> saveActiveUserName(String name) =>
      _prefs.setString(_keyActiveUserName, name);

  @override
  String? getActiveUserName() => _prefs.getString(_keyActiveUserName);

  @override
  Future<void> removeActiveUserName() => _prefs.remove(_keyActiveUserName);

  @override
  Future<void> saveActiveUserId(String id) =>
      _prefs.setString(_keyActiveUserId, id);

  @override
  String? getActiveUserId() => _prefs.getString(_keyActiveUserId);

  @override
  Future<void> removeActiveUserId() => _prefs.remove(_keyActiveUserId);

  @override
  Future<void> saveActiveUserEmail(String email) =>
      _prefs.setString(_keyActiveUserEmail, email);

  @override
  String? getActiveUserEmail() => _prefs.getString(_keyActiveUserEmail);

  @override
  Future<void> removeActiveUserEmail() => _prefs.remove(_keyActiveUserEmail);

  // Settings
  @override
  Future<void> saveAppTheme(String theme) =>
      _prefs.setString(_keyAppTheme, theme);

  @override
  String? getAppTheme() => _prefs.getString(_keyAppTheme);

  @override
  Future<void> saveAppLanguage(String lang) =>
      _prefs.setString(_keyAppLanguage, lang);

  @override
  String? getAppLanguage() => _prefs.getString(_keyAppLanguage);

  @override
  Future<void> clearAll() => _prefs.clear();
}
