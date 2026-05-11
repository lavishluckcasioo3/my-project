import 'dart:convert';
import '../../models/connected_device_model.dart';
import '../../models/wifi_info_model.dart';

class JsonParserService {
  /// Safe JSON decode
  static Map<String, dynamic>? safeDecode(dynamic data) {
    try {
      if (data is Map) return Map<String, dynamic>.from(data);
      if (data is String) return jsonDecode(data);
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Parse device list from JSON (generic format)
  static List<ConnectedDeviceModel> parseDeviceList(dynamic data) {
    final devices = <ConnectedDeviceModel>[];
    final json = safeDecode(data);
    if (json == null) return devices;

    // Try common JSON structures
    List<dynamic>? deviceList;

    // Format 1: { "hosts": [...] }
    if (json['hosts'] is List) deviceList = json['hosts'];
    // Format 2: { "host_info": [...] }
    if (json['host_info'] is List) deviceList = json['host_info'];
    // Format 3: { "data": { "devices": [...] } }
    if (json['data'] is Map && json['data']['devices'] is List) {
      deviceList = json['data']['devices'];
    }
    // Format 4: { "online_list": [...] }
    if (json['online_list'] is List) deviceList = json['online_list'];

    if (deviceList == null) return devices;

    for (final item in deviceList) {
      if (item is Map) {
        devices.add(ConnectedDeviceModel(
          id: item['mac'] ?? item['macAddress'] ?? item['id'] ?? '',
          name: item['name'] ?? item['hostname'] ?? item['deviceName'] ?? 'Unknown',
          macAddress: item['mac'] ?? item['macAddress'] ?? item['MAC'] ?? '',
          ipAddress: item['ip'] ?? item['ipAddress'] ?? item['IP'] ?? '',
          status: _parseStatus(item),
          isBlocked: item['blocked'] == true || item['is_blocked'] == '1',
        ));
      }
    }

    return devices;
  }

  /// Parse WiFi settings from JSON (generic format)
  static WifiInfoModel? parseWifiSettings(dynamic data) {
    final json = safeDecode(data);
    if (json == null) return null;

    // Try common structures
    Map<String, dynamic>? wifiData;
    if (json['wireless'] is Map) wifiData = Map<String, dynamic>.from(json['wireless']);
    if (json['wifi'] is Map) wifiData = Map<String, dynamic>.from(json['wifi']);
    if (json['data'] is Map) wifiData = Map<String, dynamic>.from(json['data']);

    wifiData ??= json;

    return WifiInfoModel(
      ssid: wifiData['ssid'] ?? wifiData['SSID'] ?? '',
      password: wifiData['password'] ?? wifiData['psk_key'] ?? wifiData['key'],
      isEnabled: wifiData['enable'] == 'on' ||
          wifiData['enable'] == true ||
          wifiData['enabled'] == '1',
      encryption: _parseEncryption(wifiData['security'] ?? wifiData['security_type']),
      band: _parseBand(wifiData['band'] ?? wifiData['frequency']),
      channel: int.tryParse(wifiData['channel']?.toString() ?? ''),
    );
  }

  static DeviceStatus _parseStatus(Map item) {
    final active = item['active'] ?? item['online'] ?? item['status'];
    if (active == true || active == '1' || active == 'online') {
      return DeviceStatus.online;
    }
    if (item['blocked'] == true || item['is_blocked'] == '1') {
      return DeviceStatus.blocked;
    }
    return DeviceStatus.offline;
  }

  static WifiEncryption _parseEncryption(String? value) {
    if (value == null) return WifiEncryption.wpa2Psk;
    final lower = value.toLowerCase();
    if (lower.contains('wpa3')) return WifiEncryption.wpa3;
    if (lower.contains('wpa2')) return WifiEncryption.wpa2Psk;
    if (lower.contains('wpa')) return WifiEncryption.wpaPsk;
    if (lower.contains('wep')) return WifiEncryption.wep;
    if (lower.contains('none') || lower.contains('open')) return WifiEncryption.none;
    return WifiEncryption.wpa2Psk;
  }

  static WifiBand _parseBand(String? value) {
    if (value == null) return WifiBand.band2_4GHz;
    if (value.contains('5')) return WifiBand.band5GHz;
    if (value.contains('dual')) return WifiBand.dual;
    return WifiBand.band2_4GHz;
  }
}
