import '../../core/utils/network_utils.dart';

class GatewayDetector {
  /// Detect the default gateway IP
  static Future<String?> detectGateway() async {
    try {
      final gateway = await NetworkUtils.getGatewayIP();
      if (gateway != null && gateway.isNotEmpty) {
        return gateway;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Verify if gateway is accessible
  static Future<bool> verifyGateway(String ip) async {
    return await NetworkUtils.isReachable(ip);
  }

  /// Get full network context
  static Future<Map<String, String?>> getNetworkContext() async {
    final info = await NetworkUtils.getNetworkInfo();
    return info;
  }

  /// Try to detect gateway on common ports
  static Future<Map<String, bool>> probeGatewayPorts(String ip) async {
    final ports = [80, 443, 8080, 8443, 8888];
    final results = <String, bool>{};

    for (final port in ports) {
      results['$port'] = await NetworkUtils.isReachable(
        ip,
        port: port,
        timeout: const Duration(seconds: 2),
      );
    }

    return results;
  }
}
