import 'dart:convert';
import '../../../core/constants/api_constants.dart';
import '../../../models/wifi_info_model.dart';
import '../../../models/session_model.dart';
import '../../network/dio_client.dart';

class TPLinkWifi {
  final DioClient _client = DioClient();
  final SessionModel session;
  TPLinkWifi({required this.session});

  Future<WifiInfoModel?> getWifiSettings() async {
    try {
      final path = session.token.isNotEmpty ? '/stok=${session.token}/ds' : ApiConstants.tplinkWifi;
      final response = await _client.post(path, data: jsonEncode({'wireless': {'table': 'wireless'}, 'method': 'get'}), headers: {'Content-Type': 'application/json'});
      if (response.statusCode == 200) {
        final d = response.data is String ? jsonDecode(response.data) : response.data;
        final w = d['wireless'];
        if (w is Map) return WifiInfoModel(ssid: w['ssid'] ?? '', password: w['psk_key'], isEnabled: w['enable'] == 'on');
      }
      return null;
    } catch (e) { return null; }
  }

  Future<bool> changeSSID(String newSSID) async {
    try {
      final path = session.token.isNotEmpty ? '/stok=${session.token}/ds' : ApiConstants.tplinkWifi;
      final response = await _client.post(path, data: jsonEncode({'wireless': {'table': 'wireless', 'para': {'ssid': newSSID}}, 'method': 'set'}), headers: {'Content-Type': 'application/json'});
      return response.statusCode == 200;
    } catch (e) { return false; }
  }

  Future<bool> changePassword(String newPassword) async {
    try {
      final path = session.token.isNotEmpty ? '/stok=${session.token}/ds' : ApiConstants.tplinkWifi;
      final response = await _client.post(path, data: jsonEncode({'wireless': {'table': 'wireless', 'para': {'psk_key': newPassword, 'security_type': 'wpa2_psk'}}, 'method': 'set'}), headers: {'Content-Type': 'application/json'});
      return response.statusCode == 200;
    } catch (e) { return false; }
  }

  Future<bool> toggleWifi(bool enable) async {
    try {
      final path = session.token.isNotEmpty ? '/stok=${session.token}/ds' : ApiConstants.tplinkWifi;
      final response = await _client.post(path, data: jsonEncode({'wireless': {'table': 'wireless', 'para': {'enable': enable ? 'on' : 'off'}}, 'method': 'set'}), headers: {'Content-Type': 'application/json'});
      return response.statusCode == 200;
    } catch (e) { return false; }
  }
}
