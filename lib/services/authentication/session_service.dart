import '../../models/session_model.dart';
import '../storage/local_storage.dart';
import '../storage/secure_storage.dart';

class SessionService {
  final LocalStorage _localStorage = LocalStorage();
  final SecureStorage _secureStorage = SecureStorage();
  SessionModel? _currentSession;

  SessionModel? get currentSession => _currentSession;
  bool get isLoggedIn => _currentSession?.isValid ?? false;

  Future<void> saveSession(SessionModel session) async {
    _currentSession = session;
    await _localStorage.saveSession(session.toJson());
    await _secureStorage.saveToken(session.token);
  }

  Future<SessionModel?> loadSession() async {
    final data = _localStorage.getSession();
    if (data == null) return null;
    final session = SessionModel.fromJson(data);
    if (session.isValid) { _currentSession = session; return session; }
    await clearSession();
    return null;
  }

  Future<void> refreshSession() async {
    if (_currentSession == null) return;
    _currentSession = _currentSession!.copyWith(expiresAt: DateTime.now().add(const Duration(minutes: 5)));
    await _localStorage.saveSession(_currentSession!.toJson());
  }

  Future<void> clearSession() async {
    _currentSession = null;
    await _localStorage.clearSession();
    await _secureStorage.delete('auth_token');
  }
}
