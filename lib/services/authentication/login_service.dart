import 'package:dio/dio.dart';
import '../../models/router_model.dart';
import '../../models/login_model.dart';
import '../../models/session_model.dart';
import '../network/dio_client.dart';
import '../../core/constants/api_constants.dart';
import '../../core/utils/encryption.dart';

class LoginResult {
  final bool success;
  final String? message;
  final SessionModel? session;
  final Map<String, String>? cookies;

  LoginResult({
    required this.success,
    this.message,
    this.session,
    this.cookies,
  });
}

class LoginService {
  final DioClient _client = DioClient();

  /// Login to router based on brand
  Future<LoginResult> login(LoginModel credentials, RouterBrand brand) async {
    switch (brand) {
      case RouterBrand.huawei:
        return await _loginHuawei(credentials);
      case RouterBrand.tplink:
        return await _loginTPLink(credentials);
      case RouterBrand.fiberhome:
        return await _loginFiberHome(credentials);
      case RouterBrand.tenda:
        return await _loginTenda(credentials);
      case RouterBrand.zte:
        return await _loginZTE(credentials);
      case RouterBrand.ptcl:
        return await _loginPTCL(credentials);
      default:
        return await _loginGeneric(credentials);
    }
  }

  /// Huawei router login
  Future<LoginResult> _loginHuawei(LoginModel credentials) async {
    try {
      _client.initialize(baseUrl: credentials.routerIP);

      // Get CSRF token first
      final tokenResponse = await _client.get(ApiConstants.huaweiToken);
      String? token;
      if (tokenResponse.statusCode == 200) {
        final data = tokenResponse.data.toString();
        final tokenMatch = RegExp(r'TokInfo">(.+?)<').firstMatch(data);
        token = tokenMatch?.group(1);
      }

      // Login with encoded password
      final encodedPassword = Encryption.base64Encode(credentials.password);
      final loginData = {
        'Username': credentials.username,
        'Password': encodedPassword,
      };

      final headers = <String, String>{};
      if (token != null) {
        headers['__RequestVerificationToken'] = token;
      }

      final response = await _client.post(
        ApiConstants.huaweiLogin,
        data: loginData,
        headers: headers,
      );

      if (response.statusCode == 200) {
        return LoginResult(
          success: true,
          message: 'Login successful',
          session: SessionModel(
            sessionId: Encryption.generateToken(length: 16),
            token: token ?? '',
            routerIP: credentials.routerIP,
            routerBrand: 'huawei',
            username: credentials.username,
            createdAt: DateTime.now(),
            expiresAt: DateTime.now().add(const Duration(minutes: 5)),
          ),
        );
      }

      return LoginResult(success: false, message: 'Login failed');
    } catch (e) {
      return LoginResult(success: false, message: e.toString());
    }
  }

  /// TP-Link router login
  Future<LoginResult> _loginTPLink(LoginModel credentials) async {
    try {
      _client.initialize(baseUrl: credentials.routerIP);

      final encodedAuth = Encryption.base64Encode(
        '${credentials.username}:${credentials.password}',
      );

      final response = await _client.post(
        ApiConstants.tplinkLogin,
        data: {
          'method': 'do',
          'login': {
            'password': encodedAuth,
          },
        },
        headers: {'Authorization': 'Basic $encodedAuth'},
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final stok = data is Map ? data['stok'] : null;

        return LoginResult(
          success: true,
          message: 'Login successful',
          session: SessionModel(
            sessionId: Encryption.generateToken(length: 16),
            token: stok?.toString() ?? '',
            routerIP: credentials.routerIP,
            routerBrand: 'tplink',
            username: credentials.username,
            createdAt: DateTime.now(),
            expiresAt: DateTime.now().add(const Duration(minutes: 10)),
          ),
        );
      }

      return LoginResult(success: false, message: 'Login failed');
    } catch (e) {
      return LoginResult(success: false, message: e.toString());
    }
  }

  /// FiberHome router login
  Future<LoginResult> _loginFiberHome(LoginModel credentials) async {
    try {
      _client.initialize(baseUrl: credentials.routerIP);

      final response = await _client.post(
        ApiConstants.fiberhomeLogin,
        data: 'Username=${credentials.username}&Password=${credentials.password}',
        options: Options(contentType: 'application/x-www-form-urlencoded'),
      );

      final success = response.statusCode == 200 ||
          response.statusCode == 302;

      return LoginResult(
        success: success,
        message: success ? 'Login successful' : 'Login failed',
        session: success
            ? SessionModel(
                sessionId: Encryption.generateToken(length: 16),
                token: '',
                routerIP: credentials.routerIP,
                routerBrand: 'fiberhome',
                username: credentials.username,
                createdAt: DateTime.now(),
                expiresAt: DateTime.now().add(const Duration(minutes: 5)),
              )
            : null,
      );
    } catch (e) {
      return LoginResult(success: false, message: e.toString());
    }
  }

  /// Tenda router login
  Future<LoginResult> _loginTenda(LoginModel credentials) async {
    try {
      _client.initialize(baseUrl: credentials.routerIP);

      final response = await _client.post(
        ApiConstants.tendaLogin,
        data: 'username=${credentials.username}&password=${credentials.password}',
        options: Options(contentType: 'application/x-www-form-urlencoded'),
      );

      final success = response.statusCode == 200;

      return LoginResult(
        success: success,
        message: success ? 'Login successful' : 'Login failed',
        session: success
            ? SessionModel(
                sessionId: Encryption.generateToken(length: 16),
                token: '',
                routerIP: credentials.routerIP,
                routerBrand: 'tenda',
                username: credentials.username,
                createdAt: DateTime.now(),
                expiresAt: DateTime.now().add(const Duration(minutes: 5)),
              )
            : null,
      );
    } catch (e) {
      return LoginResult(success: false, message: e.toString());
    }
  }

  /// ZTE router login
  Future<LoginResult> _loginZTE(LoginModel credentials) async {
    try {
      _client.initialize(baseUrl: credentials.routerIP);

      final response = await _client.post(
        ApiConstants.zteLogin,
        data: 'Username=${credentials.username}&Password=${credentials.password}',
        options: Options(contentType: 'application/x-www-form-urlencoded'),
      );

      final success = response.statusCode == 200;

      return LoginResult(
        success: success,
        message: success ? 'Login successful' : 'Login failed',
        session: success
            ? SessionModel(
                sessionId: Encryption.generateToken(length: 16),
                token: '',
                routerIP: credentials.routerIP,
                routerBrand: 'zte',
                username: credentials.username,
                createdAt: DateTime.now(),
                expiresAt: DateTime.now().add(const Duration(minutes: 5)),
              )
            : null,
      );
    } catch (e) {
      return LoginResult(success: false, message: e.toString());
    }
  }

  /// PTCL router login
  Future<LoginResult> _loginPTCL(LoginModel credentials) async {
    return await _loginFiberHome(credentials); // Same mechanism
  }

  /// Generic router login (form-based)
  Future<LoginResult> _loginGeneric(LoginModel credentials) async {
    try {
      _client.initialize(baseUrl: credentials.routerIP);

      final response = await _client.post(
        '/login.cgi',
        data: 'username=${credentials.username}&password=${credentials.password}',
        options: Options(contentType: 'application/x-www-form-urlencoded'),
      );

      final success = response.statusCode == 200 ||
          response.statusCode == 302;

      return LoginResult(
        success: success,
        message: success ? 'Login successful' : 'Login failed',
        session: success
            ? SessionModel(
                sessionId: Encryption.generateToken(length: 16),
                token: '',
                routerIP: credentials.routerIP,
                routerBrand: 'unknown',
                username: credentials.username,
                createdAt: DateTime.now(),
                expiresAt: DateTime.now().add(const Duration(minutes: 5)),
              )
            : null,
      );
    } catch (e) {
      return LoginResult(success: false, message: e.toString());
    }
  }
}
