import '../../models/connected_device_model.dart';
import '../../models/wifi_info_model.dart';
import '../../models/session_model.dart';

/// Abstract base class for all router handlers
/// Each router brand implements this interface
abstract class BaseRouterHandler {
  final String routerIP;
  final SessionModel session;

  BaseRouterHandler({
    required this.routerIP,
    required this.session,
  });

  // ============ DEVICE MANAGEMENT ============

  /// Get list of connected devices
  Future<List<ConnectedDeviceModel>> getConnectedDevices();

  /// Block a device by MAC address
  Future<bool> blockDevice(String macAddress);

  /// Unblock a device by MAC address
  Future<bool> unblockDevice(String macAddress);

  /// Get list of blocked devices
  Future<List<ConnectedDeviceModel>> getBlockedDevices();

  // ============ WIFI MANAGEMENT ============

  /// Get current WiFi settings
  Future<WifiInfoModel?> getWifiSettings();

  /// Change WiFi SSID
  Future<bool> changeSSID(String newSSID);

  /// Change WiFi password
  Future<bool> changePassword(String newPassword);

  /// Toggle WiFi on/off
  Future<bool> toggleWifi(bool enable);

  /// Toggle guest WiFi
  Future<bool> toggleGuestWifi(bool enable);

  /// Set guest WiFi settings
  Future<bool> setGuestWifi({required String ssid, required String password});

  // ============ ROUTER MANAGEMENT ============

  /// Reboot the router
  Future<bool> rebootRouter();

  /// Get router status info
  Future<Map<String, dynamic>> getRouterStatus();

  /// Get router uptime
  Future<int?> getUptime();

  // ============ SECURITY ============

  /// Enable/disable MAC filtering
  Future<bool> toggleMACFiltering(bool enable);

  /// Add MAC to whitelist/blacklist
  Future<bool> addMACFilter(String macAddress, {bool isBlacklist = true});

  /// Remove MAC from filter list
  Future<bool> removeMACFilter(String macAddress);

  /// Get MAC filter list
  Future<List<String>> getMACFilterList();
}
