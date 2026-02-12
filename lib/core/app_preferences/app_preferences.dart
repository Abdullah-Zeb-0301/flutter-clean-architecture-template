import 'package:muebly/core/app_preferences/base_storage.dart';

class AppPreferences extends BaseStorage {
  AppPreferences();

  final String _authTokenKey = 'auth_token';
  final String _userIdKey = 'user_id';
  final String _refreshTokenKey = 'refresh_token';
  final String _appLocale = 'app_locale';
  final String _userRoleKey = 'user_role';

  void setAppLocale(String locale) {
    store<String>(_appLocale, locale);
  }

  void clearAppLocale() {
    remove(_appLocale);
  }

  String? getAppLocale() {
    return retrieve<String>(_appLocale);
  }

  Future<void> setToken(String token) async {
    await store<String>(_authTokenKey, token);
  }

  String? getToken() {
    return retrieve<String>(_authTokenKey);
  }

  Future<void> setUserId(String userId) async {
    await store<String>(_userIdKey, userId);
  }

  String? getUserId() {
    return retrieve<String>(_userIdKey);
  }

  Future<void> setUserRole(String role) async {
    await store<String>(_userRoleKey, role);
  }

  String? getUserRole() {
    return retrieve<String>(_userRoleKey);
  }

  void removeUserRole() {
    remove(_userRoleKey);
  }

  Future<void> setRefreshToken(String token) async {
    await store<String>(_refreshTokenKey, token);
  }

  String? getRefreshToken() {
    return retrieve<String>(_refreshTokenKey);
  }

  void clearAuthData() {
    remove(_authTokenKey);
    remove(_refreshTokenKey);
    remove(_userIdKey);
    remove(_userRoleKey);
  }

  void clearAll() {
    removeAll();
  }
}
