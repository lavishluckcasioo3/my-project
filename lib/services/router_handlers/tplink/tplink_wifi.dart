import 'dart:convert';
import '../../../core/constants/api_constants.dart';
import '../../../models/wifi_info_model.dart';
import '../../../models/session_model.dart';
import '../../network/dio_client.dart';

class TPLinkWifi {
  final DioClient _client = DioClient();
  final SessionModel session;

  TPLinkWifi({required this.session});

  /// Get WiFi settings
  Future<WifiInfoModel?> getWifiSettings() async {
    try {
      final path = session.token.isNotEmpty
          ? '/stok=${session.token}/ds'
          : ApiConstants.tplinkWifi;

      final response = await _client.post(
        path,
        data: jsonEncode({
          'wireless': {'table': 'wireless'},
          'method': 'get',
        }),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        return _parseWifiSettings(response.data);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Change SSID
  Future<bool> changeSSID(String newSSID) async {
    try {
      final path = session.token.isNotEmpty
          ? '/stok=${session.token}/ds'
          : ApiConstants.tplinkWifi;

      final response = await _client.post(
        path,
        data: jsonEncode({
          'wireless': {
            'table': 'wireless',
            'para': {'ssid': newSSID},
          },
          'method': 'set',
        }),
        headers: {'Content-Type': 'application/json'},
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// Change WiFi password
  Future<bool> changePassword(String newPassword) async {
    try {
      final path = session.token.isNotEmpty
          ? '/stok=${session.token}/ds'
          : ApiConstants.tplinkWifi;

      final response = await _client.post(
        path,
        data: jsonEncode({
          'wireless': {
            'table': 'wireless',
            'para': {
              'psk_key': newPassword,
              'psk_cipher_type': 'aes',
              'security_type': 'wpa2_psk',
            },
          },
          'method': 'set',
        }),
        headers: {'Content-Type': 'application/json'},
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// Toggle WiFi
  Future<bool> toggleWifi(bool enable) async {
    try {
      final path = session.token.isNotEmpty
          ? '/stok=${session.token}/ds'
          : ApiConstants.tplinkWifi;

      final response = await _client.post(
        path,
        data: jsonEncode({
          'wireless': {
            'table': 'wireless',
            'para': {'enable': enable ? 'on' : 'off'},
          },
          'method': 'set',
        }),
        headers: {'Content-Type': 'application/json'},
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  WifiInfoModel? _parseWifiSettings(dynamic data) {
    try {
      Map<String, dynamic> jsonData;
      if (data is String) {
        jsonData = jsonDecode(data);
      } else {
        jsonData = Map<String, dynamic>.from(data);
      }

      final wireless = jsonData['wireless'];
      if (wireless is Map) {
        return WifiInfoModel(
          ssid: wireless['ssid'] ?? '',
          password: wireless['psk_key'],
          isEnabled: wireless['enable'] == 'on',
          encryption: WifiEncryption.wpa2Psk,
          band: WifiBand.band2_4GHz,
        );
      }
    } catch (e) {
      // Parsing error
    }
    return null;
  }
}
