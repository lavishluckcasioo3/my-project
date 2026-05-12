import 'dart:io';
import '../constants/router_ips.dart';

class IPScanner {
  IPScanner._();

  static Future<String?> findRouterIP() async {
    for (final ip in RouterIPs.commonGateways) {
      final isReachable = await _checkIP(ip);
      if (isReachable) return ip;
    }
    return null;
  }

  static Future<String?> findBrandIP(List<String> ips) async {
    for (final ip in ips) {
      if (!_isIPAddress(ip)) continue;
      final isReachable = await _checkIP(ip);
      if (isReachable) return ip;
    }
    return null;
  }

  static Future<bool> _checkIP(String ip) async {
    try {
      final socket = await Socket.connect(ip, 80, timeout: const Duration(seconds: 2));
      socket.destroy();
      return true;
    } catch (e) {
      try {
        final socket = await Socket.connect(ip, 443, timeout: const Duration(seconds: 2));
        socket.destroy();
        return true;
      } catch (e) { return false; }
    }
  }

  static bool _isIPAddress(String value) {
    final ipRegex = RegExp(r'^((25[0-5]|2[0-4]\d|[01]?\d\d?)\.){3}(25[0-5]|2[0-4]\d|[01]?\d\d?)$');
    return ipRegex.hasMatch(value);
  }

  static Future<List<String>> scanSubnet(String gatewayIP) async {
    final List<String> activeDevices = [];
    final parts = gatewayIP.split('.');
    if (parts.length != 4) return activeDevices;
    final subnet = '${parts[0]}.${parts[1]}.${parts[2]}';
    final List<Future<void>> futures = [];
    for (int i = 1; i <= 254; i++) {
      final ip = '$subnet.$i';
      futures.add(_checkIP(ip).then((r) { if (r) activeDevices.add(ip); }));
    }
    await Future.wait(futures);
    activeDevices.sort();
    return activeDevices;
  }
}
