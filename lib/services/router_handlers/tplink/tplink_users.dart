import 'dart:convert';
import '../../../core/constants/api_constants.dart';
import '../../../models/connected_device_model.dart';
import '../../../models/session_model.dart';
import '../../network/dio_client.dart';

class TPLinkUsers {
  final DioClient _client = DioClient();
  final SessionModel session;

  TPLinkUsers({required this.session});

  /// Get connected devices
  Future<List<ConnectedDeviceModel>> getConnectedDevices() async {
    try {
      final path = session.token.isNotEmpty
          ? '/stok=${session.token}/ds'
          : ApiConstants.tplinkDevices;

      final response = await _client.post(
        path,
        data: jsonEncode({
          'hosts_info': {'table': 'host_info'},
          'method': 'get',
        }),
        headers: {
          'Content-Type': 'application/json',
          if (session.cookies != null)
            'Cookie': session.cookies!.entries
                .map((e) => '${e.key}=${e.value}')
                .join('; '),
        },
      );

      if (response.statusCode == 200) {
        return _parseDevices(response.data);
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  /// Block a device
  Future<bool> blockDevice(String macAddress) async {
    try {
      final path = session.token.isNotEmpty
          ? '/stok=${session.token}/ds'
          : '/cgi-bin/luci/admin/access_control';

      final response = await _client.post(
        path,
        data: jsonEncode({
          'hosts_info': {
            'table': 'blocked_list',
            'para': {'mac': macAddress, 'is_blocked': '1'},
          },
          'method': 'add',
        }),
        headers: {'Content-Type': 'application/json'},
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// Unblock a device
  Future<bool> unblockDevice(String macAddress) async {
    try {
      final path = session.token.isNotEmpty
          ? '/stok=${session.token}/ds'
          : '/cgi-bin/luci/admin/access_control';

      final response = await _client.post(
        path,
        data: jsonEncode({
          'hosts_info': {
            'table': 'blocked_list',
            'para': {'mac': macAddress},
          },
          'method': 'delete',
        }),
        headers: {'Content-Type': 'application/json'},
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// Parse device list from response
  List<ConnectedDeviceModel> _parseDevices(dynamic data) {
    final devices = <ConnectedDeviceModel>[];

    try {
      Map<String, dynamic> jsonData;
      if (data is String) {
        jsonData = jsonDecode(data);
      } else {
        jsonData = Map<String, dynamic>.from(data);
      }

      final hostInfo = jsonData['hosts_info'];
      if (hostInfo is Map && hostInfo['host_info'] is List) {
        for (final host in hostInfo['host_info']) {
          devices.add(ConnectedDeviceModel(
            id: host['mac'] ?? '',
            name: host['name'] ?? host['hostname'] ?? 'Unknown',
            macAddress: host['mac'] ?? '',
            ipAddress: host['ip'] ?? '',
            status: host['is_cur_host'] == '1'
                ? DeviceStatus.online
                : DeviceStatus.offline,
            isBlocked: host['is_blocked'] == '1',
          ));
        }
      }
    } catch (e) {
      // Parsing error
    }

    return devices;
  }
}
