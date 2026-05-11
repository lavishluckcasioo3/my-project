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

  // Route names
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

  /// Generate route based on route settings
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _buildRoute(const SplashScreen(), settings);
      case routerSelection:
        return _buildRoute(const RouterSelectionScreen(), settings);
      case autoDetection:
        return _buildRoute(const AutoDetectionScreen(), settings);
      case login:
        return _buildRoute(const LoginScreen(), settings);
      case dashboard:
        return _buildRoute(const DashboardScreen(), settings);
      case connectedDevices:
        return _buildRoute(const ConnectedDevicesScreen(), settings);
      case blockedDevices:
        return _buildRoute(const BlockedDevicesScreen(), settings);
      case wifiSettings:
        return _buildRoute(const WifiSettingsScreen(), settings);
      case routerSettings:
        return _buildRoute(const RouterSettingsScreen(), settings);
      case security:
        return _buildRoute(const SecurityScreen(), settings);
      case profile:
        return _buildRoute(const ProfileScreen(), settings);
      default:
        return _buildRoute(
          Scaffold(
            body: Center(
              child: Text('Route not found: ${settings.name}'),
            ),
          ),
          settings,
        );
    }
  }

  /// Build a MaterialPageRoute with transition
  static MaterialPageRoute _buildRoute(Widget page, RouteSettings settings) {
    return MaterialPageRoute(
      builder: (_) => page,
      settings: settings,
    );
  }

  /// Navigate with fade transition
  static Route<dynamic> fadeRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  /// Navigate with slide transition
  static Route<dynamic> slideRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}
