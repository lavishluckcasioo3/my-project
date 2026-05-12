import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

class AppPermissions {
  AppPermissions._();

  static Future<bool> requestAllPermissions() async {
    final locationGranted = await requestLocationPermission();
    await requestNearbyDevicesPermission();
    return locationGranted;
  }

  static Future<bool> requestLocationPermission() async {
    final status = await Permission.locationWhenInUse.status;
    if (status.isGranted) return true;
    final result = await Permission.locationWhenInUse.request();
    return result.isGranted;
  }

  static Future<bool> requestNearbyDevicesPermission() async {
    if (!Platform.isAndroid) return true;
    final status = await Permission.nearbyWifiDevices.status;
    if (status.isGranted) return true;
    final result = await Permission.nearbyWifiDevices.request();
    return result.isGranted;
  }

  static Future<bool> hasAllPermissions() async {
    return await Permission.locationWhenInUse.isGranted;
  }

  static Future<bool> openSettings() async {
    return await openAppSettings();
  }
}
