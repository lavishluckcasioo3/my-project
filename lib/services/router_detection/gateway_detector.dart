import '../../core/utils/network_utils.dart';

class GatewayDetector {
  static Future<String?> detectGateway() async {
    try {
      final gateway = await NetworkUtils.getGatewayIP();
      if (gateway != null && gateway.isNotEmpty) return gateway;
      return null;
    } catch (e) { return null; }
  }

  static Future<bool> verifyGateway(String ip) async {
    return await NetworkUtils.isReachable(ip);
  }

  static Future<Map<String, String?>> getNetworkContext() async {
    return await NetworkUtils.getNetworkInfo();
  }
}
