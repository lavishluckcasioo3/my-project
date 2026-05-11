import 'package:flutter/material.dart';
import '../models/login_model.dart';
import '../models/router_model.dart';
import '../models/session_model.dart';
import '../services/authentication/login_service.dart';
import '../services/authentication/session_service.dart';
import '../services/authentication/auto_login_service.dart';
import '../services/storage/local_storage.dart';
import '../services/storage/secure_storage.dart';

enum AuthStatus {
  initial,
  loading,
  authenticated,
  unauthenticated,
  error,
}

class AuthProvider extends ChangeNotifier {
  final LoginService _loginService = LoginService();
  final SessionService _sessionService = SessionService();
  final AutoLoginService _autoLoginService = AutoLoginService();
  final LocalStorage _localStorage = LocalStorage();
  final SecureStorage _secureStorage = SecureStorage();

  AuthStatus _status = AuthStatus.initial;
  SessionModel? _session;
  String? _errorMessage;
  bool _rememberMe = false;

  // Getters
  AuthStatus get status => _status;
  SessionModel? get session => _session;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _status == AuthStatus.authenticated;
  bool get isLoading => _status == AuthStatus.loading;
  bool get rememberMe => _rememberMe;

  /// Initialize auth state
  Future<void> initialize() async {
    _rememberMe = _localStorage.getRememberLogin();

    // Try auto login
    if (_rememberMe) {
      _status = AuthStatus.loading;
      notifyListeners();

      final success = await _autoLoginService.attemptAutoLogin();
      if (success) {
        _session = _sessionService.currentSession;
        _status = AuthStatus.authenticated;
      } else {
        _status = AuthStatus.unauthenticated;
      }
    } else {
      _status = AuthStatus.unauthenticated;
    }
    notifyListeners();
  }

  /// Login to router
  Future<bool> login({
    required String username,
    required String password,
    required String routerIP,
    required RouterBrand brand,
    bool rememberMe = false,
  }) async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final loginModel = LoginModel(
        username: username,
        password: password,
        routerIP: routerIP,
        routerBrand: brand.name,
        rememberMe: rememberMe,
        loginTime: DateTime.now(),
      );

      final result = await _loginService.login(loginModel, brand);

      if (result.success && result.session != null) {
        _session = result.session;
        _status = AuthStatus.authenticated;
        _rememberMe = rememberMe;

        // Save session
        await _sessionService.saveSession(result.session!);

        // Save credentials if remember me
        if (rememberMe) {
          await _autoLoginService.saveAutoLoginData(
            username: username,
            password: password,
            routerIP: routerIP,
            brand: brand.name,
          );
        }

        notifyListeners();
        return true;
      } else {
        _status = AuthStatus.error;
        _errorMessage = result.message ?? 'Login failed';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _status = AuthStatus.error;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Logout
  Future<void> logout() async {
    _status = AuthStatus.unauthenticated;
    _session = null;
    _errorMessage = null;

    await _sessionService.clearSession();

    if (!_rememberMe) {
      await _autoLoginService.clearAutoLoginData();
    }

    notifyListeners();
  }

  /// Toggle remember me
  void toggleRememberMe(bool value) {
    _rememberMe = value;
    _localStorage.setRememberLogin(value);
    notifyListeners();
  }

  /// Refresh session
  Future<void> refreshSession() async {
    await _sessionService.refreshSession();
    _session = _sessionService.currentSession;
    notifyListeners();
  }

  /// Check if session is still valid
  bool isSessionValid() {
    return _session?.isValid ?? false;
  }

  /// Clear error
  void clearError() {
    _errorMessage = null;
    if (_status == AuthStatus.error) {
      _status = AuthStatus.unauthenticated;
    }
    notifyListeners();
  }
}
