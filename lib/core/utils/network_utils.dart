import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:network_info_plus/network_info_plus.dart';

class NetworkUtils {
  NetworkUtils._();

  static final NetworkInfo _networkInfo = NetworkInfo();
  static final Connectivity _connectivity = Connectivity();

  static Future<bool> isConnectedToWifi() async {
    final result = await _connectivity.checkConnectivity();
    return result.contains(ConnectivityResult.wifi);
  }

  static Future<String?> getWifiName() async {
    try { return await _networkInfo.getWifiName(); } catch (e) { return null; }
  }

  static Future<String?> getWifiBSSID() async {
    try { return await _networkInfo.getWifiBSSID(); } catch (e) { return null; }
  }

  static Future<String?> getWifiIP() async {
    try { return await _networkInfo.getWifiIP(); } catch (e) { return null; }
  }

  static Future<String?> getGatewayIP() async {
    try { return await _networkInfo.getWifiGatewayIP(); } catch (e) { return null; }
  }

  static Future<bool> isReachable(String ip, {int port = 80, Duration timeout = const Duration(seconds: 3)}) async {
    try {
      final socket = await Socket.connect(ip, port, timeout: timeout);
      socket.destroy();
      return true;
    } catch (e) { return false; }
  }

  static Future<Map<String, String?>> getNetworkInfo() async {
    return {
      'wifiName': await getWifiName(),
      'bssid': await getWifiBSSID(),
      'ip': await getWifiIP(),
      'gateway': await getGatewayIP(),
    };
  }
}
