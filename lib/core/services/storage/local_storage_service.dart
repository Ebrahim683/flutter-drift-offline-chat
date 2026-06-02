abstract class LocalStorageService {
  Future<void> saveLoggedInUserId(int id);
  int? getLoggedInUserId();
  Future<void> removeLoggedInUserId();

  Future<void> saveAppTheme(String theme);
  String? getAppTheme();

  Future<void> saveAppLanguage(String lang);
  String? getAppLanguage();

  Future<void> saveToken(String name, String token);
  String? getToken(String name);
  Future<void> removeToken(String name);

  Future<void> saveActiveUserName(String name);
  String? getActiveUserName();
  Future<void> removeActiveUserName();

  Future<void> saveActiveUserId(String id);
  String? getActiveUserId();
  Future<void> removeActiveUserId();

  Future<void> saveActiveUserEmail(String email);
  String? getActiveUserEmail();
  Future<void> removeActiveUserEmail();

  Future<void> clearAll();
}
