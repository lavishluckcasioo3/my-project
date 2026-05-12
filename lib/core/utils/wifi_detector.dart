import 'package:connectivity_plus/connectivity_plus.dart';
import 'network_utils.dart';

enum WifiStatus { connected, disconnected, unknown }

class WifiDetector {
  WifiDetector._();

  static Future<WifiStatus> detectStatus() async {
    try {
      final isWifi = await NetworkUtils.isConnectedToWifi();
      return isWifi ? WifiStatus.connected : WifiStatus.disconnected;
    } catch (e) { return WifiStatus.unknown; }
  }

  static Future<Map<String, String?>> getWifiDetails() async {
    return {
      'ssid': (await NetworkUtils.getWifiName())?.replaceAll('"', ''),
      'bssid': await NetworkUtils.getWifiBSSID(),
      'deviceIP': await NetworkUtils.getWifiIP(),
      'gatewayIP': await NetworkUtils.getGatewayIP(),
    };
  }

  static Stream<List<ConnectivityResult>> get onConnectivityChanged {
    return Connectivity().onConnectivityChanged;
  }
}
