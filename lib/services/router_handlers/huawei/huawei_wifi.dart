import '../../../core/constants/api_constants.dart';
import '../../../models/wifi_info_model.dart';
import '../../../models/session_model.dart';
import '../../network/dio_client.dart';

class HuaweiWifi {
  final DioClient _client = DioClient();
  final SessionModel session;
  HuaweiWifi({required this.session});

  Future<WifiInfoModel?> getWifiSettings() async {
    try {
      final response = await _client.get(ApiConstants.huaweiWifiBasic, headers: _getHeaders());
      if (response.statusCode == 200) return _parseWifiSettings(response.data.toString());
      return null;
    } catch (e) { return null; }
  }

  Future<bool> changeSSID(String newSSID) async {
    try {
      final xml = '<?xml version="1.0" encoding="UTF-8"?><request><WifiSsid>$newSSID</WifiSsid></request>';
      final response = await _client.post(ApiConstants.huaweiWifiBasic, data: xml, headers: _getHeaders());
      return response.statusCode == 200;
    } catch (e) { return false; }
  }

  Future<bool> changePassword(String newPassword) async {
    try {
      final xml = '<?xml version="1.0" encoding="UTF-8"?><request><WifiWpapsk>$newPassword</WifiWpapsk><WifiAuthmode>WPA2PSK</WifiAuthmode></request>';
      final response = await _client.post(ApiConstants.huaweiWifiSecurity, data: xml, headers: _getHeaders());
      return response.statusCode == 200;
    } catch (e) { return false; }
  }

  Future<bool> toggleWifi(bool enable) async {
    try {
      final xml = '<?xml version="1.0" encoding="UTF-8"?><request><WifiEnable>${enable ? '1' : '0'}</WifiEnable></request>';
      final response = await _client.post(ApiConstants.huaweiWifiBasic, data: xml, headers: _getHeaders());
      return response.statusCode == 200;
    } catch (e) { return false; }
  }

  WifiInfoModel? _parseWifiSettings(String xml) {
    final ssid = _extractValue(xml, 'WifiSsid') ?? '';
    final channel = _extractValue(xml, 'WifiChannel');
    final enabled = _extractValue(xml, 'WifiEnable');
    return WifiInfoModel(ssid: ssid, channel: channel != null ? int.tryParse(channel) : null, isEnabled: enabled == '1');
  }

  String? _extractValue(String xml, String tag) => RegExp('<$tag>(.*?)</$tag>').firstMatch(xml)?.group(1);

  Map<String, String> _getHeaders() => {
    '__RequestVerificationToken': session.token,
    'Content-Type': 'application/x-www-form-urlencoded',
    if (session.cookies != null) 'Cookie': session.cookies!['SessionID'] ?? '',
  };
}
