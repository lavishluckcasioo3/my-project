import 'package:flutter/material.dart';
import '../models/wifi_info_model.dart';
import '../models/router_model.dart';
import '../models/session_model.dart';
import '../services/router_handlers/huawei/huawei_wifi.dart';
import '../services/router_handlers/tplink/tplink_wifi.dart';

class WifiProvider extends ChangeNotifier {
  WifiInfoModel? _wifiSettings;
  bool _isLoading = false;
  String? _errorMessage;
  String? _successMessage;

  WifiInfoModel? get wifiSettings => _wifiSettings;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;

  Future<void> fetchWifiSettings({required RouterBrand brand, required SessionModel session}) async {
    _isLoading = true; _errorMessage = null; notifyListeners();
    try {
      WifiInfoModel? settings;
      switch (brand) {
        case RouterBrand.huawei: settings = await HuaweiWifi(session: session).getWifiSettings(); break;
        case RouterBrand.tplink: settings = await TPLinkWifi(session: session).getWifiSettings(); break;
        default: _errorMessage = 'Brand not supported yet';
      }
      if (settings != null) _wifiSettings = settings;
      else _errorMessage ??= 'Failed to fetch WiFi settings';
    } catch (e) { _errorMessage = e.toString(); }
    _isLoading = false; notifyListeners();
  }

  Future<bool> changeSSID({required String newSSID, required RouterBrand brand, required SessionModel session}) async {
    _isLoading = true; _errorMessage = null; notifyListeners();
    try {
      bool success = false;
      switch (brand) {
        case RouterBrand.huawei: success = await HuaweiWifi(session: session).changeSSID(newSSID); break;
        case RouterBrand.tplink: success = await TPLinkWifi(session: session).changeSSID(newSSID); break;
        default: break;
      }
      if (success) { _wifiSettings = _wifiSettings?.copyWith(ssid: newSSID); _successMessage = 'SSID changed!'; }
      else _errorMessage = 'Failed to change SSID';
      _isLoading = false; notifyListeners(); return success;
    } catch (e) { _errorMessage = e.toString(); _isLoading = false; notifyListeners(); return false; }
  }

  Future<bool> changePassword({required String newPassword, required RouterBrand brand, required SessionModel session}) async {
    _isLoading = true; _errorMessage = null; notifyListeners();
    try {
      bool success = false;
      switch (brand) {
        case RouterBrand.huawei: success = await HuaweiWifi(session: session).changePassword(newPassword); break;
        case RouterBrand.tplink: success = await TPLinkWifi(session: session).changePassword(newPassword); break;
        default: break;
      }
      if (success) { _wifiSettings = _wifiSettings?.copyWith(password: newPassword); _successMessage = 'Password changed!'; }
      else _errorMessage = 'Failed to change password';
      _isLoading = false; notifyListeners(); return success;
    } catch (e) { _errorMessage = e.toString(); _isLoading = false; notifyListeners(); return false; }
  }

  void clearMessages() { _errorMessage = null; _successMessage = null; notifyListeners(); }
  void reset() { _wifiSettings = null; _isLoading = false; _errorMessage = null; _successMessage = null; notifyListeners(); }
}
