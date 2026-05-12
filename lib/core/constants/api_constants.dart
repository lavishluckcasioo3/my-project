class ApiConstants {
  ApiConstants._();

  // Timeouts
  static const int connectionTimeout = 10000;
  static const int receiveTimeout = 15000;
  static const int sendTimeout = 10000;

  // Headers
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/x-www-form-urlencoded',
    'Accept': '*/*',
    'Connection': 'keep-alive',
  };

  // Huawei Endpoints
  static const String huaweiLogin = '/api/system/user_login';
  static const String huaweiToken = '/api/webserver/SesTokInfo';
  static const String huaweiDevices = '/api/wlan/host-list';
  static const String huaweiWifiBasic = '/api/wlan/basic-settings';
  static const String huaweiWifiSecurity = '/api/wlan/security-settings';
  static const String huaweiMacFilter = '/api/wlan/mac-filter';
  static const String huaweiReboot = '/api/device/control';

  // TP-Link Endpoints
  static const String tplinkLogin = '/cgi-bin/luci/api/xlogin';
  static const String tplinkDevices = '/cgi-bin/luci/admin/dhcp_clients';
  static const String tplinkWifi = '/cgi-bin/luci/admin/wireless';
  static const String tplinkReboot = '/cgi-bin/luci/admin/reboot';

  // FiberHome Endpoints
  static const String fiberhomeLogin = '/login.cgi';

  // Tenda Endpoints
  static const String tendaLogin = '/login/Auth';
  static const String tendaDevices = '/goform/GetOnlineList';

  // ZTE Endpoints
  static const String zteLogin = '/webFactor';
}
