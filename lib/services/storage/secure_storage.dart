import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  SecureStorage._internal();
  static final SecureStorage _instance = SecureStorage._internal();
  factory SecureStorage() => _instance;

  final FlutterSecureStorage _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  Future<void> saveUsername(String username) async => await _storage.write(key: 'router_username', value: username);
  Future<String?> getUsername() async => await _storage.read(key: 'router_username');

  Future<void> savePassword(String password) async => await _storage.write(key: 'router_password', value: password);
  Future<String?> getPassword() async => await _storage.read(key: 'router_password');

  Future<void> saveToken(String token) async => await _storage.write(key: 'auth_token', value: token);
  Future<String?> getToken() async => await _storage.read(key: 'auth_token');

  Future<void> saveSessionId(String sessionId) async => await _storage.write(key: 'session_id', value: sessionId);
  Future<String?> getSessionId() async => await _storage.read(key: 'session_id');

  Future<void> delete(String key) async => await _storage.delete(key: key);
  Future<void> clearAll() async => await _storage.deleteAll();
  Future<bool> hasCredentials() async {
    final u = await getUsername();
    final p = await getPassword();
    return u != null && p != null;
  }
}
