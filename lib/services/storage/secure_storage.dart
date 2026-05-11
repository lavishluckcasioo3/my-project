import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  SecureStorage._internal();
  static final SecureStorage _instance = SecureStorage._internal();
  factory SecureStorage() => _instance;

  final FlutterSecureStorage _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  );

  // Keys
  static const String _usernameKey = 'router_username';
  static const String _passwordKey = 'router_password';
  static const String _tokenKey = 'auth_token';
  static const String _sessionKey = 'session_id';

  /// Save username securely
  Future<void> saveUsername(String username) async {
    await _storage.write(key: _usernameKey, value: username);
  }

  /// Get saved username
  Future<String?> getUsername() async {
    return await _storage.read(key: _usernameKey);
  }

  /// Save password securely
  Future<void> savePassword(String password) async {
    await _storage.write(key: _passwordKey, value: password);
  }

  /// Get saved password
  Future<String?> getPassword() async {
    return await _storage.read(key: _passwordKey);
  }

  /// Save auth token
  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  /// Get auth token
  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  /// Save session ID
  Future<void> saveSessionId(String sessionId) async {
    await _storage.write(key: _sessionKey, value: sessionId);
  }

  /// Get session ID
  Future<String?> getSessionId() async {
    return await _storage.read(key: _sessionKey);
  }

  /// Save any key-value pair securely
  Future<void> save(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  /// Read any value by key
  Future<String?> read(String key) async {
    return await _storage.read(key: key);
  }

  /// Delete a specific key
  Future<void> delete(String key) async {
    await _storage.delete(key: key);
  }

  /// Clear all credentials
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }

  /// Check if credentials exist
  Future<bool> hasCredentials() async {
    final username = await getUsername();
    final password = await getPassword();
    return username != null && password != null;
  }
}
