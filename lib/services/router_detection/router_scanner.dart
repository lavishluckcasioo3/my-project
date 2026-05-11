import '../../core/utils/ip_scanner.dart';
import '../../core/utils/network_utils.dart';
import '../../models/router_model.dart';
import 'brand_detector.dart';
import 'gateway_detector.dart';

class ScanResult {
  final String ip;
  final RouterBrand brand;
  final bool isReachable;
  final int? port;

  ScanResult({
    required this.ip,
    required this.brand,
    required this.isReachable,
    this.port,
  });
}

class RouterScanner {
  /// Full router scan - detect IP, brand, and verify
  static Future<ScanResult?> fullScan() async {
    // Step 1: Detect gateway
    final gateway = await GatewayDetector.detectGateway();

    String? routerIP = gateway;

    // Step 2: If no gateway, scan common IPs
    if (routerIP == null) {
      routerIP = await IPScanner.findRouterIP();
    }

    if (routerIP == null) return null;

    // Step 3: Detect brand
    final brand = await BrandDetector.detectBrand(routerIP);

    // Step 4: Verify accessibility
    final isReachable = await NetworkUtils.isReachable(routerIP);

    return ScanResult(
      ip: routerIP,
      brand: brand,
      isReachable: isReachable,
    );
  }

  /// Quick scan - just find the router IP
  static Future<String?> quickScan() async {
    final gateway = await GatewayDetector.detectGateway();
    if (gateway != null) {
      final reachable = await NetworkUtils.isReachable(gateway);
      if (reachable) return gateway;
    }
    return await IPScanner.findRouterIP();
  }

  /// Scan network for all active devices
  static Future<List<String>> scanAllDevices() async {
    final gateway = await GatewayDetector.detectGateway();
    if (gateway == null) return [];
    return await IPScanner.scanSubnet(gateway);
  }

  /// Verify a specific router IP and brand
  static Future<ScanResult> verifyRouter(String ip) async {
    final isReachable = await NetworkUtils.isReachable(ip);
    RouterBrand brand = RouterBrand.unknown;

    if (isReachable) {
      brand = await BrandDetector.detectBrand(ip);
    }

    return ScanResult(
      ip: ip,
      brand: brand,
      isReachable: isReachable,
    );
  }
}
