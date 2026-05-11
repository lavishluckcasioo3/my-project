import 'dart:convert';
import '../../../models/session_model.dart';
import '../../network/dio_client.dart';

class TPLinkSecurity {
  final DioClient _client = DioClient();
  final SessionModel session;

  TPLinkSecurity({required this.session});

  /// Enable/disable MAC filtering
  Future<bool> toggleMACFiltering(bool enable) async {
    try {
      final path = session.token.isNotEmpty
          ? '/stok=${session.token}/ds'
          : '/cgi-bin/luci/admin/access_control';

      final response = await _client.post(
        path,
        data: jsonEncode({
          'access_control': {
            'table': 'filter_mode',
            'para': {'enable': enable ? '1' : '0'},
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

  /// Reboot router
  Future<bool> rebootRouter() async {
    try {
      final path = session.token.isNotEmpty
          ? '/stok=${session.token}/ds'
          : '/cgi-bin/luci/admin/reboot';

      final response = await _client.post(
        path,
        data: jsonEncode({
          'system': {'reboot': null},
          'method': 'do',
        }),
        headers: {'Content-Type': 'application/json'},
      );

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// Get MAC filter list
  Future<List<String>> getMACFilterList() async {
    try {
      final path = session.token.isNotEmpty
          ? '/stok=${session.token}/ds'
          : '/cgi-bin/luci/admin/access_control';

      final response = await _client.post(
        path,
        data: jsonEncode({
          'access_control': {'table': 'black_list'},
          'method': 'get',
        }),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        return _parseMACList(response.data);
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  List<String> _parseMACList(dynamic data) {
    final macs = <String>[];
    try {
      Map<String, dynamic> jsonData;
      if (data is String) {
        jsonData = jsonDecode(data);
      } else {
        jsonData = Map<String, dynamic>.from(data);
      }

      final blackList = jsonData['access_control']?['black_list'];
      if (blackList is List) {
        for (final entry in blackList) {
          if (entry['mac'] != null) {
            macs.add(entry['mac']);
          }
        }
      }
    } catch (e) {
      // Parsing error
    }
    return macs;
  }
}
