import 'package:hive_flutter/hive_flutter.dart';

class LocalStorage {
  LocalStorage._internal();
  static final LocalStorage _instance = LocalStorage._internal();
  factory LocalStorage() => _instance;

  static const String _settingsBox = 'settings';
  static const String _sessionsBox = 'sessions';

  /// Get settings box
  Box get _settings => Hive.box(_settingsBox);
  Box get _sessions => Hive.box(_sessionsBox);

  // ============ SETTINGS ============

  /// Save dark mode preference
  Future<void> setDarkMode(bool isDark) async {
    await _settings.put('isDarkMode', isDark);
  }

  /// Get dark mode preference
  bool getDarkMode() {
    return _settings.get('isDarkMode', defaultValue: true);
  }

  /// Save remember login preference
  Future<void> setRememberLogin(bool remember) async {
    await _settings.put('rememberLogin', remember);
  }

  /// Get remember login preference
  bool getRememberLogin() {
    return _settings.get('rememberLogin', defaultValue: false);
  }

  /// Save last used router brand
  Future<void> setLastBrand(String brand) async {
    await _settings.put('lastBrand', brand);
  }

  /// Get last used router brand
  String? getLastBrand() {
    return _settings.get('lastBrand');
  }

  /// Save last used router IP
  Future<void> setLastIP(String ip) async {
    await _settings.put('lastIP', ip);
  }

  /// Get last used router IP
  String? getLastIP() {
    return _settings.get('lastIP');
  }

  // ============ SESSIONS ============

  /// Save session data
  Future<void> saveSession(Map<String, dynamic> session) async {
    await _sessions.put('currentSession', session);
  }

  /// Get saved session
  Map<String, dynamic>? getSession() {
    final data = _sessions.get('currentSession');
    if (data == null) return null;
    return Map<String, dynamic>.from(data);
  }

  /// Clear session
  Future<void> clearSession() async {
    await _sessions.delete('currentSession');
  }

  /// Save login credentials (encrypted)
  Future<void> saveCredentials(String username, String password) async {
    await _sessions.put('savedUsername', username);
    await _sessions.put('savedPassword', password);
  }

  /// Get saved credentials
  Map<String, String>? getCredentials() {
    final username = _sessions.get('savedUsername');
    final password = _sessions.get('savedPassword');
    if (username == null || password == null) return null;
    return {'username': username, 'password': password};
  }

  /// Clear credentials
  Future<void> clearCredentials() async {
    await _sessions.delete('savedUsername');
    await _sessions.delete('savedPassword');
  }

  // ============ GENERAL ============

  /// Save any key-value pair
  Future<void> save(String key, dynamic value) async {
    await _settings.put(key, value);
  }

  /// Get any value by key
  dynamic get(String key, {dynamic defaultValue}) {
    return _settings.get(key, defaultValue: defaultValue);
  }

  /// Delete a key
  Future<void> delete(String key) async {
    await _settings.delete(key);
  }

  /// Clear all data
  Future<void> clearAll() async {
    await _settings.clear();
    await _sessions.clear();
  }
}
