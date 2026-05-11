import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:network_info_plus/network_info_plus.dart';

class NetworkUtils {
  NetworkUtils._();

  static final NetworkInfo _networkInfo = NetworkInfo();
  static final Connectivity _connectivity = Connectivity();

  /// Check if device is connected to WiFi
  static Future<bool> isConnectedToWifi() async {
    final result = await _connectivity.checkConnectivity();
    return result.contains(ConnectivityResult.wifi);
  }

  /// Get current WiFi name (SSID)
  static Future<String?> getWifiName() async {
    try {
      return await _networkInfo.getWifiName();
    } catch (e) {
      return null;
    }
  }

  /// Get current WiFi BSSID
  static Future<String?> getWifiBSSID() async {
    try {
      return await _networkInfo.getWifiBSSID();
    } catch (e) {
      return null;
    }
  }

  /// Get device IP address on WiFi
  static Future<String?> getWifiIP() async {
    try {
      return await _networkInfo.getWifiIP();
    } catch (e) {
      return null;
    }
  }

  /// Get gateway IP address
  static Future<String?> getGatewayIP() async {
    try {
      return await _networkInfo.getWifiGatewayIP();
    } catch (e) {
      return null;
    }
  }

  /// Get subnet mask
  static Future<String?> getSubnetMask() async {
    try {
      return await _networkInfo.getWifiSubmask();
    } catch (e) {
      return null;
    }
  }

  /// Check if an IP is reachable
  static Future<bool> isReachable(String ip, {int port = 80, Duration timeout = const Duration(seconds: 3)}) async {
    try {
      final socket = await Socket.connect(ip, port, timeout: timeout);
      socket.destroy();
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Scan for active hosts on the network
  static Future<List<String>> scanNetwork(String baseIP) async {
    final List<String> activeHosts = [];
    final parts = baseIP.split('.');
    if (parts.length != 4) return activeHosts;

    final subnet = '${parts[0]}.${parts[1]}.${parts[2]}';
    final futures = <Future>[];

    for (int i = 1; i <= 254; i++) {
      final ip = '$subnet.$i';
      futures.add(
        isReachable(ip, timeout: const Duration(seconds: 1)).then((reachable) {
          if (reachable) activeHosts.add(ip);
        }),
      );
    }

    await Future.wait(futures);
    return activeHosts;
  }

  /// Get network info summary
  static Future<Map<String, String?>> getNetworkInfo() async {
    return {
      'wifiName': await getWifiName(),
      'bssid': await getWifiBSSID(),
      'ip': await getWifiIP(),
      'gateway': await getGatewayIP(),
      'subnet': await getSubnetMask(),
    };
  }
}
