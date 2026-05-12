import 'dart:convert';
import '../../models/connected_device_model.dart';
import '../../models/wifi_info_model.dart';

class JsonParserService {
  static Map<String, dynamic>? safeDecode(dynamic data) {
    try {
      if (data is Map) return Map<String, dynamic>.from(data);
      if (data is String) return jsonDecode(data);
      return null;
    } catch (e) { return null; }
  }

  static List<ConnectedDeviceModel> parseDeviceList(dynamic data) {
    final devices = <ConnectedDeviceModel>[];
    final json = safeDecode(data);
    if (json == null) return devices;
    List<dynamic>? deviceList;
    if (json['hosts'] is List) deviceList = json['hosts'];
    if (json['host_info'] is List) deviceList = json['host_info'];
    if (json['data'] is Map && json['data']['devices'] is List) deviceList = json['data']['devices'];
    if (json['online_list'] is List) deviceList = json['online_list'];
    if (deviceList == null) return devices;
    for (final item in deviceList) {
      if (item is Map) {
        devices.add(ConnectedDeviceModel(
          id: item['mac'] ?? item['id'] ?? '',
          name: item['name'] ?? item['hostname'] ?? 'Unknown',
          macAddress: item['mac'] ?? item['macAddress'] ?? '',
          ipAddress: item['ip'] ?? item['ipAddress'] ?? '',
          status: (item['active'] == true || item['online'] == '1') ? DeviceStatus.online : DeviceStatus.offline,
          isBlocked: item['blocked'] == true || item['is_blocked'] == '1',
        ));
      }
    }
    return devices;
  }

  static WifiInfoModel? parseWifiSettings(dynamic data) {
    final json = safeDecode(data);
    if (json == null) return null;
    Map<String, dynamic>? wifiData;
    if (json['wireless'] is Map) wifiData = Map<String, dynamic>.from(json['wireless']);
    if (json['wifi'] is Map) wifiData = Map<String, dynamic>.from(json['wifi']);
    wifiData ??= json;
    return WifiInfoModel(ssid: wifiData['ssid'] ?? wifiData['SSID'] ?? '', password: wifiData['password'] ?? wifiData['psk_key'], isEnabled: wifiData['enable'] == 'on' || wifiData['enable'] == true);
  }
}
