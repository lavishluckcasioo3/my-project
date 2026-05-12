import 'dart:convert';
import '../../../core/constants/api_constants.dart';
import '../../../core/utils/encryption.dart';
import '../../../models/login_model.dart';
import '../../../models/session_model.dart';
import '../../network/dio_client.dart';

class TPLinkLogin {
  final DioClient _client = DioClient();

  Future<SessionModel?> login(LoginModel credentials) async {
    try {
      _client.initialize(baseUrl: credentials.routerIP);
      final encodedAuth = Encryption.base64Encode('${credentials.username}:${credentials.password}');
      final response = await _client.post(ApiConstants.tplinkLogin, data: jsonEncode({'method': 'do', 'login': {'password': encodedAuth}}), headers: {'Content-Type': 'application/json'});
      if (response.statusCode == 200) {
        final data = response.data;
        String? stok;
        if (data is Map) stok = data['stok']?.toString();
        else if (data is String) { final j = jsonDecode(data); stok = j['stok']?.toString(); }
        if (stok != null && stok.isNotEmpty) {
          return SessionModel(sessionId: Encryption.generateToken(length: 16), token: stok, routerIP: credentials.routerIP, routerBrand: 'tplink', username: credentials.username, createdAt: DateTime.now(), expiresAt: DateTime.now().add(const Duration(minutes: 10)));
        }
      }
      return null;
    } catch (e) { return null; }
  }
}
