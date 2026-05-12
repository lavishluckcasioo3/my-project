import '../../core/utils/network_utils.dart';
import '../../core/utils/ip_scanner.dart';
import '../../core/constants/router_ips.dart';
import '../../models/router_model.dart';

class AutoIPDetector {
  static Future<String?> detectRouterIP({RouterBrand? brand}) async {
    final gatewayIP = await NetworkUtils.getGatewayIP();
    if (gatewayIP != null && gatewayIP.isNotEmpty) {
      final reachable = await NetworkUtils.isReachable(gatewayIP);
      if (reachable) return gatewayIP;
    }
    if (brand != null) {
      final brandIP = await _scanBrandIPs(brand);
      if (brandIP != null) return brandIP;
    }
    return await IPScanner.findRouterIP();
  }

  static Future<String?> _scanBrandIPs(RouterBrand brand) async {
    List<String> ips;
    switch (brand) {
      case RouterBrand.huawei: ips = RouterIPs.huaweiIPs; break;
      case RouterBrand.tplink: ips = RouterIPs.tplinkIPs; break;
      case RouterBrand.fiberhome: ips = RouterIPs.fiberhomeIPs; break;
      case RouterBrand.tenda: ips = RouterIPs.tendaIPs; break;
      case RouterBrand.zte: ips = RouterIPs.zteIPs; break;
      case RouterBrand.ptcl: ips = RouterIPs.ptclIPs; break;
      default: ips = RouterIPs.commonGateways;
    }
    return await IPScanner.findBrandIP(ips);
  }
}
