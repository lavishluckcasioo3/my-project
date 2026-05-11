import 'package:dio/dio.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/utils/encryption.dart';
import '../../../models/login_model.dart';
import '../../../models/session_model.dart';
import '../../network/dio_client.dart';

class HuaweiLogin {
  final DioClient _client = DioClient();

  /// Perform Huawei router login
  Future<SessionModel?> login(LoginModel credentials) async {
    try {
      _client.initialize(baseUrl: credentials.routerIP);

      // Step 1: Get session token
      final tokenResponse = await _client.get(ApiConstants.huaweiToken);
      String sessionToken = '';
      String cookie = '';

      if (tokenResponse.statusCode == 200) {
        final body = tokenResponse.data.toString();
        // Extract SesTokInfo
        final sesMatch = RegExp(r'SesInfo">(.+?)<').firstMatch(body);
        final tokMatch = RegExp(r'TokInfo">(.+?)<').firstMatch(body);
        cookie = sesMatch?.group(1) ?? '';
        sessionToken = tokMatch?.group(1) ?? '';
      }

      // Step 2: Encode password
      final hashedPassword = Encryption.base64Encode(credentials.password);

      // Step 3: Login request
      final loginXml = '''<?xml version="1.0" encoding="UTF-8"?>
<request>
<Username>${credentials.username}</Username>
<Password>$hashedPassword</Password>
<password_type>4</password_type>
</request>''';

      final response = await _client.post(
        ApiConstants.huaweiLogin,
        data: loginXml,
        headers: {
          '__RequestVerificationToken': sessionToken,
          'Content-Type': 'application/x-www-form-urlencoded',
          if (cookie.isNotEmpty) 'Cookie': cookie,
        },
      );

      if (response.statusCode == 200) {
        final responseBody = response.data.toString();
        if (responseBody.contains('<response>') &&
            !responseBody.contains('error')) {
          return SessionModel(
            sessionId: Encryption.generateToken(length: 16),
            token: sessionToken,
            routerIP: credentials.routerIP,
            routerBrand: 'huawei',
            username: credentials.username,
            createdAt: DateTime.now(),
            expiresAt: DateTime.now().add(const Duration(minutes: 5)),
            cookies: {'SessionID': cookie},
            headers: {'__RequestVerificationToken': sessionToken},
          );
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Refresh session token
  Future<String?> refreshToken(String routerIP) async {
    try {
      final response = await _client.get(ApiConstants.huaweiToken);
      if (response.statusCode == 200) {
        final body = response.data.toString();
        final tokMatch = RegExp(r'TokInfo">(.+?)<').firstMatch(body);
        return tokMatch?.group(1);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
