import '../../core/utils/network_utils.dart';
import '../../core/utils/ip_scanner.dart';
import '../../core/constants/router_ips.dart';
import '../../models/router_model.dart';

class AutoIPDetector {
  /// Detect router IP automatically
  /// Priority: Gateway IP > Brand-specific scan > Common gateway scan
  static Future<String?> detectRouterIP({RouterBrand? brand}) async {
    // Step 1: Try to get gateway IP from system
    final gatewayIP = await NetworkUtils.getGatewayIP();
    if (gatewayIP != null && gatewayIP.isNotEmpty) {
      final reachable = await NetworkUtils.isReachable(gatewayIP);
      if (reachable) return gatewayIP;
    }

    // Step 2: If brand is known, scan brand-specific IPs
    if (brand != null) {
      final brandIP = await _scanBrandIPs(brand);
      if (brandIP != null) return brandIP;
    }

    // Step 3: Scan common gateway IPs
    final commonIP = await IPScanner.findRouterIP();
    if (commonIP != null) return commonIP;

    return null;
  }

  /// Scan brand-specific IP addresses
  static Future<String?> _scanBrandIPs(RouterBrand brand) async {
    List<String> ips;
    switch (brand) {
      case RouterBrand.huawei:
        ips = RouterIPs.huaweiIPs;
        break;
      case RouterBrand.tplink:
        ips = RouterIPs.tplinkIPs;
        break;
      case RouterBrand.fiberhome:
        ips = RouterIPs.fiberhomeIPs;
        break;
      case RouterBrand.tenda:
        ips = RouterIPs.tendaIPs;
        break;
      case RouterBrand.zte:
        ips = RouterIPs.zteIPs;
        break;
      case RouterBrand.ptcl:
        ips = RouterIPs.ptclIPs;
        break;
      default:
        ips = RouterIPs.commonGateways;
    }
    return await IPScanner.findBrandIP(ips);
  }

  /// Get all network info for detection
  static Future<Map<String, String?>> getNetworkDetails() async {
    return await NetworkUtils.getNetworkInfo();
  }
}
