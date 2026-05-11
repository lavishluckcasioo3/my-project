import '../../../core/constants/api_constants.dart';
import '../../../models/wifi_info_model.dart';
import '../../../models/session_model.dart';
import '../../network/dio_client.dart';

class HuaweiWifi {
  final DioClient _client = DioClient();
  final SessionModel session;

  HuaweiWifi({required this.session});

  /// Get WiFi settings
  Future<WifiInfoModel?> getWifiSettings() async {
    try {
      final response = await _client.get(
        ApiConstants.huaweiWifiBasic,
        headers: _getHeaders(),
      );

      if (response.statusCode == 200) {
        return _parseWifiSettings(response.data.toString());
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Change WiFi SSID
  Future<bool> changeSSID(String newSSID) async {
    try {
      final xml = '''<?xml version="1.0" encoding="UTF-8"?>
<request>
<WifiSsid>$newSSID</WifiSsid>
</request>''';

      final response = await _client.post(
        ApiConstants.huaweiWifiBasic,
        data: xml,
        headers: _getHeaders(),
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// Change WiFi password
  Future<bool> changePassword(String newPassword) async {
    try {
      final xml = '''<?xml version="1.0" encoding="UTF-8"?>
<request>
<WifiWpapsk>$newPassword</WifiWpapsk>
<WifiAuthmode>WPA2PSK</WifiAuthmode>
<WifiBasicencryptionmodes>AES</WifiBasicencryptionmodes>
</request>''';

      final response = await _client.post(
        ApiConstants.huaweiWifiSecurity,
        data: xml,
        headers: _getHeaders(),
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// Toggle WiFi on/off
  Future<bool> toggleWifi(bool enable) async {
    try {
      final xml = '''<?xml version="1.0" encoding="UTF-8"?>
<request>
<WifiEnable>${enable ? '1' : '0'}</WifiEnable>
</request>''';

      final response = await _client.post(
        ApiConstants.huaweiWifiBasic,
        data: xml,
        headers: _getHeaders(),
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// Parse WiFi settings from XML response
  WifiInfoModel? _parseWifiSettings(String xml) {
    final ssid = _extractValue(xml, 'WifiSsid') ?? '';
    final channel = _extractValue(xml, 'WifiChannel');
    final enabled = _extractValue(xml, 'WifiEnable');

    return WifiInfoModel(
      ssid: ssid,
      channel: channel != null ? int.tryParse(channel) : null,
      isEnabled: enabled == '1',
      encryption: WifiEncryption.wpa2Psk,
      band: WifiBand.band2_4GHz,
    );
  }

  String? _extractValue(String xml, String tag) {
    final regex = RegExp('<$tag>(.*?)</$tag>');
    return regex.firstMatch(xml)?.group(1);
  }

  Map<String, String> _getHeaders() {
    return {
      '__RequestVerificationToken': session.token,
      'Content-Type': 'application/x-www-form-urlencoded',
      if (session.cookies != null)
        'Cookie': session.cookies!['SessionID'] ?? '',
    };
  }
}
