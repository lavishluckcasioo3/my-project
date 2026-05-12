import '../../core/utils/ip_scanner.dart';
import '../../core/utils/network_utils.dart';
import '../../models/router_model.dart';
import 'brand_detector.dart';
import 'gateway_detector.dart';

class ScanResult {
  final String ip;
  final RouterBrand brand;
  final bool isReachable;
  ScanResult({required this.ip, required this.brand, required this.isReachable});
}

class RouterScanner {
  static Future<ScanResult?> fullScan() async {
    final gateway = await GatewayDetector.detectGateway();
    String? routerIP = gateway;
    if (routerIP == null) routerIP = await IPScanner.findRouterIP();
    if (routerIP == null) return null;
    final brand = await BrandDetector.detectBrand(routerIP);
    final isReachable = await NetworkUtils.isReachable(routerIP);
    return ScanResult(ip: routerIP, brand: brand, isReachable: isReachable);
  }

  static Future<String?> quickScan() async {
    final gateway = await GatewayDetector.detectGateway();
    if (gateway != null) {
      final reachable = await NetworkUtils.isReachable(gateway);
      if (reachable) return gateway;
    }
    return await IPScanner.findRouterIP();
  }

  static Future<List<String>> scanAllDevices() async {
    final gateway = await GatewayDetector.detectGateway();
    if (gateway == null) return [];
    return await IPScanner.scanSubnet(gateway);
  }
}
