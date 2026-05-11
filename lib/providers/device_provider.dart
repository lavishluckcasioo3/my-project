import 'package:flutter/material.dart';
import '../models/connected_device_model.dart';
import '../models/router_model.dart';
import '../models/session_model.dart';
import '../services/router_handlers/huawei/huawei_users.dart';
import '../services/router_handlers/tplink/tplink_users.dart';

enum DeviceListStatus {
  idle,
  loading,
  loaded,
  error,
}

class DeviceProvider extends ChangeNotifier {
  List<ConnectedDeviceModel> _devices = [];
  List<ConnectedDeviceModel> _blockedDevices = [];
  DeviceListStatus _status = DeviceListStatus.idle;
  String? _errorMessage;
  String? _successMessage;

  // Getters
  List<ConnectedDeviceModel> get devices => _devices;
  List<ConnectedDeviceModel> get blockedDevices => _blockedDevices;
  List<ConnectedDeviceModel> get onlineDevices =>
      _devices.where((d) => d.status == DeviceStatus.online).toList();
  int get totalDevices => _devices.length;
  int get onlineCount => onlineDevices.length;
  int get blockedCount => _blockedDevices.length;
  DeviceListStatus get status => _status;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;
  bool get isLoading => _status == DeviceListStatus.loading;

  /// Fetch connected devices
  Future<void> fetchDevices({
    required RouterBrand brand,
    required SessionModel session,
  }) async {
    _status = DeviceListStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      List<ConnectedDeviceModel> fetchedDevices = [];

      switch (brand) {
        case RouterBrand.huawei:
          final handler = HuaweiUsers(session: session);
          fetchedDevices = await handler.getConnectedDevices();
          break;
        case RouterBrand.tplink:
          final handler = TPLinkUsers(session: session);
          fetchedDevices = await handler.getConnectedDevices();
          break;
        default:
          _errorMessage = 'Router brand not supported yet';
          _status = DeviceListStatus.error;
          notifyListeners();
          return;
      }

      _devices = fetchedDevices.where((d) => !d.isBlocked).toList();
      _blockedDevices = fetchedDevices.where((d) => d.isBlocked).toList();
      _status = DeviceListStatus.loaded;
    } catch (e) {
      _status = DeviceListStatus.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  /// Block a device
  Future<bool> blockDevice({
    required ConnectedDeviceModel device,
    required RouterBrand brand,
    required SessionModel session,
  }) async {
    _errorMessage = null;
    notifyListeners();

    try {
      bool success = false;

      switch (brand) {
        case RouterBrand.huawei:
          final handler = HuaweiUsers(session: session);
          success = await handler.blockDevice(device.macAddress);
          break;
        case RouterBrand.tplink:
          final handler = TPLinkUsers(session: session);
          success = await handler.blockDevice(device.macAddress);
          break;
        default:
          break;
      }

      if (success) {
        final blockedDevice = device.copyWith(
          status: DeviceStatus.blocked,
          isBlocked: true,
        );
        _devices.removeWhere((d) => d.macAddress == device.macAddress);
        _blockedDevices.add(blockedDevice);
        _successMessage = '${device.name} blocked successfully';
      } else {
        _errorMessage = 'Failed to block ${device.name}';
      }

      notifyListeners();
      return success;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Unblock a device
  Future<bool> unblockDevice({
    required ConnectedDeviceModel device,
    required RouterBrand brand,
    required SessionModel session,
  }) async {
    _errorMessage = null;
    notifyListeners();

    try {
      bool success = false;

      switch (brand) {
        case RouterBrand.huawei:
          final handler = HuaweiUsers(session: session);
          success = await handler.unblockDevice(device.macAddress);
          break;
        case RouterBrand.tplink:
          final handler = TPLinkUsers(session: session);
          success = await handler.unblockDevice(device.macAddress);
          break;
        default:
          break;
      }

      if (success) {
        final unblockedDevice = device.copyWith(
          status: DeviceStatus.online,
          isBlocked: false,
        );
        _blockedDevices.removeWhere((d) => d.macAddress == device.macAddress);
        _devices.add(unblockedDevice);
        _successMessage = '${device.name} unblocked successfully';
      } else {
        _errorMessage = 'Failed to unblock ${device.name}';
      }

      notifyListeners();
      return success;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Search devices by name or MAC
  List<ConnectedDeviceModel> searchDevices(String query) {
    if (query.isEmpty) return _devices;
    final lowerQuery = query.toLowerCase();
    return _devices.where((d) {
      return d.name.toLowerCase().contains(lowerQuery) ||
          d.macAddress.toLowerCase().contains(lowerQuery) ||
          d.ipAddress.contains(lowerQuery);
    }).toList();
  }

  /// Clear messages
  void clearMessages() {
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }

  /// Reset state
  void reset() {
    _devices = [];
    _blockedDevices = [];
    _status = DeviceListStatus.idle;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }
}
