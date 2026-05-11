import 'package:flutter/material.dart';
import '../models/wifi_info_model.dart';
import '../models/router_model.dart';
import '../models/session_model.dart';
import '../services/router_handlers/huawei/huawei_wifi.dart';
import '../services/router_handlers/tplink/tplink_wifi.dart';

enum WifiActionStatus {
  idle,
  loading,
  success,
  error,
}

class WifiProvider extends ChangeNotifier {
  WifiInfoModel? _wifiSettings;
  WifiActionStatus _status = WifiActionStatus.idle;
  String? _errorMessage;
  String? _successMessage;

  // Getters
  WifiInfoModel? get wifiSettings => _wifiSettings;
  WifiActionStatus get status => _status;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;
  bool get isLoading => _status == WifiActionStatus.loading;

  /// Fetch current WiFi settings
  Future<void> fetchWifiSettings({
    required RouterBrand brand,
    required SessionModel session,
  }) async {
    _status = WifiActionStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      WifiInfoModel? settings;

      switch (brand) {
        case RouterBrand.huawei:
          final handler = HuaweiWifi(session: session);
          settings = await handler.getWifiSettings();
          break;
        case RouterBrand.tplink:
          final handler = TPLinkWifi(session: session);
          settings = await handler.getWifiSettings();
          break;
        default:
          _errorMessage = 'Router brand not supported yet';
          _status = WifiActionStatus.error;
          notifyListeners();
          return;
      }

      if (settings != null) {
        _wifiSettings = settings;
        _status = WifiActionStatus.success;
      } else {
        _status = WifiActionStatus.error;
        _errorMessage = 'Failed to fetch WiFi settings';
      }
    } catch (e) {
      _status = WifiActionStatus.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  /// Change WiFi SSID
  Future<bool> changeSSID({
    required String newSSID,
    required RouterBrand brand,
    required SessionModel session,
  }) async {
    _status = WifiActionStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      bool success = false;

      switch (brand) {
        case RouterBrand.huawei:
          final handler = HuaweiWifi(session: session);
          success = await handler.changeSSID(newSSID);
          break;
        case RouterBrand.tplink:
          final handler = TPLinkWifi(session: session);
          success = await handler.changeSSID(newSSID);
          break;
        default:
          _errorMessage = 'Router brand not supported yet';
          _status = WifiActionStatus.error;
          notifyListeners();
          return false;
      }

      if (success) {
        _wifiSettings = _wifiSettings?.copyWith(ssid: newSSID);
        _status = WifiActionStatus.success;
        _successMessage = 'SSID changed successfully';
      } else {
        _status = WifiActionStatus.error;
        _errorMessage = 'Failed to change SSID';
      }

      notifyListeners();
      return success;
    } catch (e) {
      _status = WifiActionStatus.error;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Change WiFi password
  Future<bool> changePassword({
    required String newPassword,
    required RouterBrand brand,
    required SessionModel session,
  }) async {
    _status = WifiActionStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      bool success = false;

      switch (brand) {
        case RouterBrand.huawei:
          final handler = HuaweiWifi(session: session);
          success = await handler.changePassword(newPassword);
          break;
        case RouterBrand.tplink:
          final handler = TPLinkWifi(session: session);
          success = await handler.changePassword(newPassword);
          break;
        default:
          _errorMessage = 'Router brand not supported yet';
          _status = WifiActionStatus.error;
          notifyListeners();
          return false;
      }

      if (success) {
        _wifiSettings = _wifiSettings?.copyWith(password: newPassword);
        _status = WifiActionStatus.success;
        _successMessage = 'Password changed successfully';
      } else {
        _status = WifiActionStatus.error;
        _errorMessage = 'Failed to change password';
      }

      notifyListeners();
      return success;
    } catch (e) {
      _status = WifiActionStatus.error;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Toggle WiFi on/off
  Future<bool> toggleWifi({
    required bool enable,
    required RouterBrand brand,
    required SessionModel session,
  }) async {
    _status = WifiActionStatus.loading;
    notifyListeners();

    try {
      bool success = false;

      switch (brand) {
        case RouterBrand.huawei:
          final handler = HuaweiWifi(session: session);
          success = await handler.toggleWifi(enable);
          break;
        case RouterBrand.tplink:
          final handler = TPLinkWifi(session: session);
          success = await handler.toggleWifi(enable);
          break;
        default:
          break;
      }

      if (success) {
        _wifiSettings = _wifiSettings?.copyWith(isEnabled: enable);
        _status = WifiActionStatus.success;
        _successMessage = enable ? 'WiFi enabled' : 'WiFi disabled';
      } else {
        _status = WifiActionStatus.error;
        _errorMessage = 'Failed to toggle WiFi';
      }

      notifyListeners();
      return success;
    } catch (e) {
      _status = WifiActionStatus.error;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Clear messages
  void clearMessages() {
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }

  /// Reset state
  void reset() {
    _wifiSettings = null;
    _status = WifiActionStatus.idle;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }
}
