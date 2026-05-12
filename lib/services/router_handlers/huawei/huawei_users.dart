import '../../../core/constants/api_constants.dart';
import '../../../models/connected_device_model.dart';
import '../../../models/session_model.dart';
import '../../network/dio_client.dart';

class HuaweiUsers {
  final DioClient _client = DioClient();
  final SessionModel session;
  HuaweiUsers({required this.session});

  Future<List<ConnectedDeviceModel>> getConnectedDevices() async {
    try {
      final response = await _client.get(ApiConstants.huaweiDevices, headers: {
        '__RequestVerificationToken': session.token,
        if (session.cookies != null) 'Cookie': session.cookies!['SessionID'] ?? '',
      });
      if (response.statusCode == 200) return _parseDeviceList(response.data.toString());
      return [];
    } catch (e) { return []; }
  }

  Future<bool> blockDevice(String macAddress) async {
    try {
      final xml = '<?xml version="1.0" encoding="UTF-8"?><request><Ssids><Ssid><WifiMacFilterMac0>$macAddress</WifiMacFilterMac0></Ssid></Ssids></request>';
      final response = await _client.post(ApiConstants.huaweiMacFilter, data: xml, headers: {'__RequestVerificationToken': session.token, 'Content-Type': 'application/x-www-form-urlencoded'});
      return response.statusCode == 200;
    } catch (e) { return false; }
  }

  Future<bool> unblockDevice(String macAddress) async {
    try {
      final response = await _client.post('${ApiConstants.huaweiMacFilter}/delete', data: '<request><Mac>$macAddress</Mac></request>', headers: {'__RequestVerificationToken': session.token, 'Content-Type': 'application/x-www-form-urlencoded'});
      return response.statusCode == 200;
    } catch (e) { return false; }
  }

  List<ConnectedDeviceModel> _parseDeviceList(String xml) {
    final devices = <ConnectedDeviceModel>[];
    final hostRegex = RegExp(r'<Host>(.*?)</Host>', dotAll: true);
    for (final match in hostRegex.allMatches(xml)) {
      final hostXml = match.group(1) ?? '';
      final name = _extract(hostXml, 'HostName');
      final mac = _extract(hostXml, 'MacAddress');
      final ip = _extract(hostXml, 'IpAddress');
      final connected = _extract(hostXml, 'Active');
      if (mac != null && ip != null) {
        devices.add(ConnectedDeviceModel(id: mac, name: name ?? 'Unknown', macAddress: mac, ipAddress: ip, status: connected == '1' ? DeviceStatus.online : DeviceStatus.offline));
      }
    }
    return devices;
  }

  String? _extract(String xml, String tag) => RegExp('<$tag>(.*?)</$tag>').firstMatch(xml)?.group(1);
}
