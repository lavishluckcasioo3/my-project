import 'dart:io';
import '../constants/router_ips.dart';

class IPScanner {
  IPScanner._();

  /// Scan common gateway IPs to find the router
  static Future<String?> findRouterIP() async {
    for (final ip in RouterIPs.commonGateways) {
      final isReachable = await _checkIP(ip);
      if (isReachable) {
        return ip;
      }
    }
    return null;
  }

  /// Scan a specific list of IPs for a brand
  static Future<String?> findBrandIP(List<String> ips) async {
    for (final ip in ips) {
      // Skip non-IP entries (like domain names)
      if (!_isIPAddress(ip)) continue;
      final isReachable = await _checkIP(ip);
      if (isReachable) {
        return ip;
      }
    }
    return null;
  }

  /// Check if a specific IP is reachable on port 80 or 443
  static Future<bool> _checkIP(String ip) async {
    try {
      final socket = await Socket.connect(
        ip,
        80,
        timeout: const Duration(seconds: 2),
      );
      socket.destroy();
      return true;
    } catch (e) {
      try {
        final socket = await Socket.connect(
          ip,
          443,
          timeout: const Duration(seconds: 2),
        );
        socket.destroy();
        return true;
      } catch (e) {
        return false;
      }
    }
  }

  /// Validate if string is an IP address
  static bool _isIPAddress(String value) {
    final ipRegex = RegExp(
      r'^((25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$',
    );
    return ipRegex.hasMatch(value);
  }

  /// Scan entire subnet for active devices
  static Future<List<String>> scanSubnet(String gatewayIP) async {
    final List<String> activeDevices = [];
    final parts = gatewayIP.split('.');
    if (parts.length != 4) return activeDevices;

    final subnet = '${parts[0]}.${parts[1]}.${parts[2]}';
    final List<Future<void>> futures = [];

    for (int i = 1; i <= 254; i++) {
      final ip = '$subnet.$i';
      futures.add(
        _checkIP(ip).then((reachable) {
          if (reachable) activeDevices.add(ip);
        }),
      );
    }

    await Future.wait(futures);
    activeDevices.sort();
    return activeDevices;
  }
}
