import '../../../core/constants/api_constants.dart';
import '../../../models/session_model.dart';
import '../../network/dio_client.dart';

class HuaweiSecurity {
  final DioClient _client = DioClient();
  final SessionModel session;

  HuaweiSecurity({required this.session});

  /// Enable/disable MAC filtering
  Future<bool> toggleMACFiltering(bool enable) async {
    try {
      final xml = '''<?xml version="1.0" encoding="UTF-8"?>
<request>
<wifihostmode>${enable ? '2' : '0'}</wifihostmode>
</request>''';

      final response = await _client.post(
        ApiConstants.huaweiMacFilter,
        data: xml,
        headers: _getHeaders(),
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// Add MAC to blacklist
  Future<bool> addToBlacklist(String macAddress) async {
    try {
      final xml = '''<?xml version="1.0" encoding="UTF-8"?>
<request>
<Ssids>
<Ssid>
<WifiMacFilterMac0>$macAddress</WifiMacFilterMac0>
</Ssid>
</Ssids>
</request>''';

      final response = await _client.post(
        '${ApiConstants.huaweiMacFilter}/add',
        data: xml,
        headers: _getHeaders(),
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// Remove MAC from blacklist
  Future<bool> removeFromBlacklist(String macAddress) async {
    try {
      final xml = '''<?xml version="1.0" encoding="UTF-8"?>
<request>
<Mac>$macAddress</Mac>
</request>''';

      final response = await _client.post(
        '${ApiConstants.huaweiMacFilter}/delete',
        data: xml,
        headers: _getHeaders(),
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// Reboot router
  Future<bool> rebootRouter() async {
    try {
      final xml = '''<?xml version="1.0" encoding="UTF-8"?>
<request>
<Control>1</Control>
</request>''';

      final response = await _client.post(
        ApiConstants.huaweiReboot,
        data: xml,
        headers: _getHeaders(),
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// Get MAC filter list
  Future<List<String>> getMACFilterList() async {
    try {
      final response = await _client.get(
        ApiConstants.huaweiMacFilter,
        headers: _getHeaders(),
      );

      if (response.statusCode == 200) {
        return _parseMACList(response.data.toString());
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  List<String> _parseMACList(String xml) {
    final macs = <String>[];
    final regex = RegExp(r'WifiMacFilterMac\d+>(.*?)<');
    for (final match in regex.allMatches(xml)) {
      final mac = match.group(1);
      if (mac != null && mac.isNotEmpty) {
        macs.add(mac);
      }
    }
    return macs;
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
