import '../../models/session_model.dart';
import '../storage/local_storage.dart';
import '../storage/secure_storage.dart';

class SessionService {
  final LocalStorage _localStorage = LocalStorage();
  final SecureStorage _secureStorage = SecureStorage();

  SessionModel? _currentSession;

  SessionModel? get currentSession => _currentSession;
  bool get isLoggedIn => _currentSession?.isValid ?? false;

  /// Save session after successful login
  Future<void> saveSession(SessionModel session) async {
    _currentSession = session;
    await _localStorage.saveSession(session.toJson());
    await _secureStorage.saveToken(session.token);
    await _secureStorage.saveSessionId(session.sessionId);
  }

  /// Load session from storage
  Future<SessionModel?> loadSession() async {
    final data = _localStorage.getSession();
    if (data == null) return null;

    final session = SessionModel.fromJson(data);
    if (session.isValid) {
      _currentSession = session;
      return session;
    }

    // Session expired, clear it
    await clearSession();
    return null;
  }

  /// Refresh session (extend expiry)
  Future<void> refreshSession() async {
    if (_currentSession == null) return;

    _currentSession = _currentSession!.copyWith(
      expiresAt: DateTime.now().add(const Duration(minutes: 5)),
      status: SessionStatus.active,
    );

    await _localStorage.saveSession(_currentSession!.toJson());
  }

  /// Clear current session
  Future<void> clearSession() async {
    _currentSession = null;
    await _localStorage.clearSession();
    await _secureStorage.delete('auth_token');
    await _secureStorage.delete('session_id');
  }

  /// Check session validity
  bool isSessionValid() {
    return _currentSession?.isValid ?? false;
  }

  /// Get session token
  String? getToken() {
    return _currentSession?.token;
  }
}
