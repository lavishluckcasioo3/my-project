import '../../models/connected_device_model.dart';
import '../../models/wifi_info_model.dart';
import '../../models/session_model.dart';

abstract class BaseRouterHandler {
  final String routerIP;
  final SessionModel session;
  BaseRouterHandler({required this.routerIP, required this.session});

  Future<List<ConnectedDeviceModel>> getConnectedDevices();
  Future<bool> blockDevice(String macAddress);
  Future<bool> unblockDevice(String macAddress);
  Future<WifiInfoModel?> getWifiSettings();
  Future<bool> changeSSID(String newSSID);
  Future<bool> changePassword(String newPassword);
  Future<bool> toggleWifi(bool enable);
  Future<bool> rebootRouter();
  Future<bool> toggleMACFiltering(bool enable);
}
