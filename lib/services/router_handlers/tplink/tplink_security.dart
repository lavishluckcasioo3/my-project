import 'dart:convert';
import '../../../models/session_model.dart';
import '../../network/dio_client.dart';

class TPLinkSecurity {
  final DioClient _client = DioClient();
  final SessionModel session;
  TPLinkSecurity({required this.session});

  Future<bool> rebootRouter() async {
    try {
      final path = session.token.isNotEmpty ? '/stok=${session.token}/ds' : '/cgi-bin/luci/admin/reboot';
      final response = await _client.post(path, data: jsonEncode({'system': {'reboot': null}, 'method': 'do'}), headers: {'Content-Type': 'application/json'});
      return response.statusCode == 200;
    } catch (e) { return false; }
  }

  Future<bool> toggleMACFiltering(bool enable) async {
    try {
      final path = session.token.isNotEmpty ? '/stok=${session.token}/ds' : '/cgi-bin/luci/admin/access_control';
      final response = await _client.post(path, data: jsonEncode({'access_control': {'table': 'filter_mode', 'para': {'enable': enable ? '1' : '0'}}, 'method': 'set'}), headers: {'Content-Type': 'application/json'});
      return response.statusCode == 200;
    } catch (e) { return false; }
  }
}
