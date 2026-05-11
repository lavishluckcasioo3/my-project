import 'package:connectivity_plus/connectivity_plus.dart';
import 'network_utils.dart';

enum WifiStatus {
  connected,
  disconnected,
  noPermission,
  unknown,
}

class WifiDetector {
  WifiDetector._();

  /// Detect current WiFi connection status
  static Future<WifiStatus> detectStatus() async {
    try {
      final isWifi = await NetworkUtils.isConnectedToWifi();
      if (isWifi) {
        return WifiStatus.connected;
      }
      return WifiStatus.disconnected;
    } catch (e) {
      return WifiStatus.unknown;
    }
  }

  /// Get WiFi details
  static Future<Map<String, String?>> getWifiDetails() async {
    final ssid = await NetworkUtils.getWifiName();
    final bssid = await NetworkUtils.getWifiBSSID();
    final ip = await NetworkUtils.getWifiIP();
    final gateway = await NetworkUtils.getGatewayIP();

    return {
      'ssid': ssid?.replaceAll('"', ''),
      'bssid': bssid,
      'deviceIP': ip,
      'gatewayIP': gateway,
    };
  }

  /// Listen to connectivity changes
  static Stream<List<ConnectivityResult>> get onConnectivityChanged {
    return Connectivity().onConnectivityChanged;
  }

  /// Check if connected to any network
  static Future<bool> isConnected() async {
    final result = await Connectivity().checkConnectivity();
    return result.contains(ConnectivityResult.wifi) ||
        result.contains(ConnectivityResult.mobile);
  }
}
