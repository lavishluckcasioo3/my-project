import '../../models/login_model.dart';
import '../../models/router_model.dart';
import '../storage/local_storage.dart';
import '../storage/secure_storage.dart';
import 'login_service.dart';
import 'session_service.dart';

class AutoLoginService {
  final LoginService _loginService = LoginService();
  final SessionService _sessionService = SessionService();
  final LocalStorage _localStorage = LocalStorage();
  final SecureStorage _secureStorage = SecureStorage();

  Future<bool> attemptAutoLogin() async {
    if (!_localStorage.getRememberLogin()) return false;
    final session = await _sessionService.loadSession();
    if (session != null && session.isValid) return true;
    final hasCredentials = await _secureStorage.hasCredentials();
    if (!hasCredentials) return false;
    final username = await _secureStorage.getUsername();
    final password = await _secureStorage.getPassword();
    final lastIP = _localStorage.getLastIP();
    final lastBrand = _localStorage.getLastBrand();
    if (username == null || password == null || lastIP == null) return false;
    final loginModel = LoginModel(username: username, password: password, routerIP: lastIP, routerBrand: lastBrand, rememberMe: true);
    final brand = _parseBrand(lastBrand);
    final result = await _loginService.login(loginModel, brand);
    if (result.success && result.session != null) { await _sessionService.saveSession(result.session!); return true; }
    return false;
  }

  Future<void> saveAutoLoginData({required String username, required String password, required String routerIP, required String brand}) async {
    await _secureStorage.saveUsername(username);
    await _secureStorage.savePassword(password);
    await _localStorage.setLastIP(routerIP);
    await _localStorage.setLastBrand(brand);
    await _localStorage.setRememberLogin(true);
  }

  Future<void> clearAutoLoginData() async {
    await _secureStorage.clearAll();
    await _localStorage.setRememberLogin(false);
    await _sessionService.clearSession();
  }

  RouterBrand _parseBrand(String? brand) {
    switch (brand) {
      case 'huawei': return RouterBrand.huawei;
      case 'tplink': return RouterBrand.tplink;
      case 'fiberhome': return RouterBrand.fiberhome;
      case 'tenda': return RouterBrand.tenda;
      case 'zte': return RouterBrand.zte;
      case 'ptcl': return RouterBrand.ptcl;
      default: return RouterBrand.unknown;
    }
  }
}
