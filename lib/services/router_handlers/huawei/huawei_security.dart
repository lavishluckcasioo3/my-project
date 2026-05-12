import '../../../core/constants/api_constants.dart';
import '../../../models/session_model.dart';
import '../../network/dio_client.dart';

class HuaweiSecurity {
  final DioClient _client = DioClient();
  final SessionModel session;
  HuaweiSecurity({required this.session});

  Future<bool> toggleMACFiltering(bool enable) async {
    try {
      final xml = '<?xml version="1.0" encoding="UTF-8"?><request><wifihostmode>${enable ? '2' : '0'}</wifihostmode></request>';
      final response = await _client.post(ApiConstants.huaweiMacFilter, data: xml, headers: _getHeaders());
      return response.statusCode == 200;
    } catch (e) { return false; }
  }

  Future<bool> rebootRouter() async {
    try {
      final xml = '<?xml version="1.0" encoding="UTF-8"?><request><Control>1</Control></request>';
      final response = await _client.post(ApiConstants.huaweiReboot, data: xml, headers: _getHeaders());
      return response.statusCode == 200;
    } catch (e) { return false; }
  }

  Map<String, String> _getHeaders() => {
    '__RequestVerificationToken': session.token,
    'Content-Type': 'application/x-www-form-urlencoded',
    if (session.cookies != null) 'Cookie': session.cookies!['SessionID'] ?? '',
  };
}
