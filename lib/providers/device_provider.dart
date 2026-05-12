import 'package:flutter/material.dart';
import '../models/connected_device_model.dart';
import '../models/router_model.dart';
import '../models/session_model.dart';
import '../services/router_handlers/huawei/huawei_users.dart';
import '../services/router_handlers/tplink/tplink_users.dart';

class DeviceProvider extends ChangeNotifier {
  List<ConnectedDeviceModel> _devices = [];
  List<ConnectedDeviceModel> _blockedDevices = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<ConnectedDeviceModel> get devices => _devices;
  List<ConnectedDeviceModel> get blockedDevices => _blockedDevices;
  List<ConnectedDeviceModel> get onlineDevices => _devices.where((d) => d.status == DeviceStatus.online).toList();
  int get totalDevices => _devices.length;
  int get onlineCount => onlineDevices.length;
  int get blockedCount => _blockedDevices.length;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchDevices({required RouterBrand brand, required SessionModel session}) async {
    _isLoading = true; _errorMessage = null; notifyListeners();
    try {
      List<ConnectedDeviceModel> fetched = [];
      switch (brand) {
        case RouterBrand.huawei: fetched = await HuaweiUsers(session: session).getConnectedDevices(); break;
        case RouterBrand.tplink: fetched = await TPLinkUsers(session: session).getConnectedDevices(); break;
        default: _errorMessage = 'Brand not supported yet';
      }
      _devices = fetched.where((d) => !d.isBlocked).toList();
      _blockedDevices = fetched.where((d) => d.isBlocked).toList();
    } catch (e) { _errorMessage = e.toString(); }
    _isLoading = false; notifyListeners();
  }

  Future<bool> blockDevice({required ConnectedDeviceModel device, required RouterBrand brand, required SessionModel session}) async {
    try {
      bool success = false;
      switch (brand) {
        case RouterBrand.huawei: success = await HuaweiUsers(session: session).blockDevice(device.macAddress); break;
        case RouterBrand.tplink: success = await TPLinkUsers(session: session).blockDevice(device.macAddress); break;
        default: break;
      }
      if (success) {
        _devices.removeWhere((d) => d.macAddress == device.macAddress);
        _blockedDevices.add(device.copyWith(status: DeviceStatus.blocked, isBlocked: true));
        notifyListeners();
      }
      return success;
    } catch (e) { return false; }
  }

  Future<bool> unblockDevice({required ConnectedDeviceModel device, required RouterBrand brand, required SessionModel session}) async {
    try {
      bool success = false;
      switch (brand) {
        case RouterBrand.huawei: success = await HuaweiUsers(session: session).unblockDevice(device.macAddress); break;
        case RouterBrand.tplink: success = await TPLinkUsers(session: session).unblockDevice(device.macAddress); break;
        default: break;
      }
      if (success) {
        _blockedDevices.removeWhere((d) => d.macAddress == device.macAddress);
        _devices.add(device.copyWith(status: DeviceStatus.online, isBlocked: false));
        notifyListeners();
      }
      return success;
    } catch (e) { return false; }
  }

  List<ConnectedDeviceModel> searchDevices(String query) {
    if (query.isEmpty) return _devices;
    final q = query.toLowerCase();
    return _devices.where((d) => d.name.toLowerCase().contains(q) || d.macAddress.toLowerCase().contains(q) || d.ipAddress.contains(q)).toList();
  }

  void reset() { _devices = []; _blockedDevices = []; _isLoading = false; _errorMessage = null; notifyListeners(); }
}
