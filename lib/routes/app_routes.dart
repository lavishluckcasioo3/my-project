import 'package:flutter/material.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/router_selection/router_selection_screen.dart';
import '../screens/detection/auto_detection_screen.dart';
import '../screens/login/login_screen.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/connected_devices/connected_devices_screen.dart';
import '../screens/blocked_devices/blocked_devices_screen.dart';
import '../screens/wifi_settings/wifi_settings_screen.dart';
import '../screens/router_settings/router_settings_screen.dart';
import '../screens/security/security_screen.dart';
import '../screens/profile/profile_screen.dart';

class AppRoutes {
  AppRoutes._();
  static const String splash = '/';
  static const String routerSelection = '/router-selection';
  static const String autoDetection = '/auto-detection';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String connectedDevices = '/connected-devices';
  static const String blockedDevices = '/blocked-devices';
  static const String wifiSettings = '/wifi-settings';
  static const String routerSettings = '/router-settings';
  static const String security = '/security';
  static const String profile = '/profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash: return _build(const SplashScreen(), settings);
      case routerSelection: return _build(const RouterSelectionScreen(), settings);
      case autoDetection: return _build(const AutoDetectionScreen(), settings);
      case login: return _build(const LoginScreen(), settings);
      case dashboard: return _build(const DashboardScreen(), settings);
      case connectedDevices: return _build(const ConnectedDevicesScreen(), settings);
      case blockedDevices: return _build(const BlockedDevicesScreen(), settings);
      case wifiSettings: return _build(const WifiSettingsScreen(), settings);
      case routerSettings: return _build(const RouterSettingsScreen(), settings);
      case security: return _build(const SecurityScreen(), settings);
      case profile: return _build(const ProfileScreen(), settings);
      default: return _build(Scaffold(body: Center(child: Text('Route not found: ${settings.name}'))), settings);
    }
  }

  static MaterialPageRoute _build(Widget page, RouteSettings settings) => MaterialPageRoute(builder: (_) => page, settings: settings);
}
