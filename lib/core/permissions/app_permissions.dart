import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

class AppPermissions {
  AppPermissions._();

  /// Request all necessary permissions for the app
  static Future<bool> requestAllPermissions() async {
    final locationGranted = await requestLocationPermission();
    final nearbyDevicesGranted = await requestNearbyDevicesPermission();
    return locationGranted;
  }

  /// Request location permission (required for WiFi info on Android)
  static Future<bool> requestLocationPermission() async {
    final status = await Permission.locationWhenInUse.status;
    if (status.isGranted) return true;

    final result = await Permission.locationWhenInUse.request();
    return result.isGranted;
  }

  /// Request nearby WiFi devices permission (Android 13+)
  static Future<bool> requestNearbyDevicesPermission() async {
    if (!Platform.isAndroid) return true;

    final status = await Permission.nearbyWifiDevices.status;
    if (status.isGranted) return true;

    final result = await Permission.nearbyWifiDevices.request();
    return result.isGranted;
  }

  /// Check if location services are enabled
  static Future<bool> isLocationServiceEnabled() async {
    return await Permission.locationWhenInUse.serviceStatus.isEnabled;
  }

  /// Check if all required permissions are granted
  static Future<bool> hasAllPermissions() async {
    final location = await Permission.locationWhenInUse.isGranted;
    return location;
  }

  /// Open app settings if permission is permanently denied
  static Future<bool> openSettings() async {
    return await openAppSettings();
  }

  /// Get permission status summary
  static Future<Map<String, bool>> getPermissionStatus() async {
    return {
      'location': await Permission.locationWhenInUse.isGranted,
      'nearbyDevices': await Permission.nearbyWifiDevices.isGranted,
    };
  }
}
