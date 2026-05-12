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
  LoginResult({required this.success, this.message, this.session});
}

class LoginService {
  final DioClient _client = DioClient();

  Future<LoginResult> login(LoginModel credentials, RouterBrand brand) async {
    switch (brand) {
      case RouterBrand.huawei: return await _loginHuawei(credentials);
      case RouterBrand.tplink: return await _loginTPLink(credentials);
      default: return await _loginGeneric(credentials, brand.name);
    }
  }

  Future<LoginResult> _loginHuawei(LoginModel credentials) async {
    try {
      _client.initialize(baseUrl: credentials.routerIP);
      final tokenResponse = await _client.get(ApiConstants.huaweiToken);
      String? token;
      if (tokenResponse.statusCode == 200) {
        final data = tokenResponse.data.toString();
        final tokMatch = RegExp(r'TokInfo">(.+?)<').firstMatch(data);
        token = tokMatch?.group(1);
      }
      final encodedPassword = Encryption.base64Encode(credentials.password);
      final loginXml = '<?xml version="1.0" encoding="UTF-8"?><request><Username>${credentials.username}</Username><Password>$encodedPassword</Password><password_type>4</password_type></request>';
      final headers = <String, String>{'Content-Type': 'application/x-www-form-urlencoded'};
      if (token != null) headers['__RequestVerificationToken'] = token;
      final response = await _client.post(ApiConstants.huaweiLogin, data: loginXml, headers: headers);
      if (response.statusCode == 200) {
        return LoginResult(success: true, message: 'Login successful', session: SessionModel(
          sessionId: Encryption.generateToken(length: 16), token: token ?? '',
          routerIP: credentials.routerIP, routerBrand: 'huawei', username: credentials.username,
          createdAt: DateTime.now(), expiresAt: DateTime.now().add(const Duration(minutes: 5)),
        ));
      }
      return LoginResult(success: false, message: 'Login failed');
    } catch (e) { return LoginResult(success: false, message: e.toString()); }
  }

  Future<LoginResult> _loginTPLink(LoginModel credentials) async {
    try {
      _client.initialize(baseUrl: credentials.routerIP);
      final encodedAuth = Encryption.base64Encode('${credentials.username}:${credentials.password}');
      final response = await _client.post(ApiConstants.tplinkLogin, data: {'method': 'do', 'login': {'password': encodedAuth}}, headers: {'Authorization': 'Basic $encodedAuth'});
      if (response.statusCode == 200) {
        final data = response.data;
        final stok = data is Map ? data['stok'] : null;
        return LoginResult(success: true, message: 'Login successful', session: SessionModel(
          sessionId: Encryption.generateToken(length: 16), token: stok?.toString() ?? '',
          routerIP: credentials.routerIP, routerBrand: 'tplink', username: credentials.username,
          createdAt: DateTime.now(), expiresAt: DateTime.now().add(const Duration(minutes: 10)),
        ));
      }
      return LoginResult(success: false, message: 'Login failed');
    } catch (e) { return LoginResult(success: false, message: e.toString()); }
  }

  Future<LoginResult> _loginGeneric(LoginModel credentials, String brand) async {
    try {
      _client.initialize(baseUrl: credentials.routerIP);
      final response = await _client.post('/login.cgi', data: 'username=${credentials.username}&password=${credentials.password}', options: Options(contentType: 'application/x-www-form-urlencoded'));
      final success = response.statusCode == 200 || response.statusCode == 302;
      return LoginResult(success: success, message: success ? 'Login successful' : 'Login failed', session: success ? SessionModel(
        sessionId: Encryption.generateToken(length: 16), token: '',
        routerIP: credentials.routerIP, routerBrand: brand, username: credentials.username,
        createdAt: DateTime.now(), expiresAt: DateTime.now().add(const Duration(minutes: 5)),
      ) : null);
    } catch (e) { return LoginResult(success: false, message: e.toString()); }
  }
}
