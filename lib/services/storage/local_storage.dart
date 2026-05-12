import 'package:hive_flutter/hive_flutter.dart';

class LocalStorage {
  LocalStorage._internal();
  static final LocalStorage _instance = LocalStorage._internal();
  factory LocalStorage() => _instance;

  static const String _settingsBox = 'settings';
  static const String _sessionsBox = 'sessions';

  Box get _settings => Hive.box(_settingsBox);
  Box get _sessions => Hive.box(_sessionsBox);

  Future<void> setDarkMode(bool isDark) async => await _settings.put('isDarkMode', isDark);
  bool getDarkMode() => _settings.get('isDarkMode', defaultValue: true);

  Future<void> setRememberLogin(bool remember) async => await _settings.put('rememberLogin', remember);
  bool getRememberLogin() => _settings.get('rememberLogin', defaultValue: false);

  Future<void> setLastBrand(String brand) async => await _settings.put('lastBrand', brand);
  String? getLastBrand() => _settings.get('lastBrand');

  Future<void> setLastIP(String ip) async => await _settings.put('lastIP', ip);
  String? getLastIP() => _settings.get('lastIP');

  Future<void> saveSession(Map<String, dynamic> session) async => await _sessions.put('currentSession', session);
  Map<String, dynamic>? getSession() {
    final data = _sessions.get('currentSession');
    if (data == null) return null;
    return Map<String, dynamic>.from(data);
  }
  Future<void> clearSession() async => await _sessions.delete('currentSession');

  Future<void> saveCredentials(String username, String password) async {
    await _sessions.put('savedUsername', username);
    await _sessions.put('savedPassword', password);
  }
  Map<String, String>? getCredentials() {
    final u = _sessions.get('savedUsername');
    final p = _sessions.get('savedPassword');
    if (u == null || p == null) return null;
    return {'username': u, 'password': p};
  }
  Future<void> clearCredentials() async {
    await _sessions.delete('savedUsername');
    await _sessions.delete('savedPassword');
  }

  Future<void> save(String key, dynamic value) async => await _settings.put(key, value);
  dynamic get(String key, {dynamic defaultValue}) => _settings.get(key, defaultValue: defaultValue);
  Future<void> clearAll() async { await _settings.clear(); await _sessions.clear(); }
}
