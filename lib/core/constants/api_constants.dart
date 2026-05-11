class ApiConstants {
  ApiConstants._();

  // Timeouts
  static const int connectionTimeout = 10000; // 10 seconds
  static const int receiveTimeout = 15000; // 15 seconds
  static const int sendTimeout = 10000; // 10 seconds

  // Retry
  static const int maxRetries = 3;
  static const int retryDelay = 1000; // 1 second

  // Session
  static const int sessionTimeout = 300; // 5 minutes
  static const String sessionKey = 'router_session';
  static const String tokenKey = 'auth_token';
  static const String cookieKey = 'session_cookie';

  // Headers
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/x-www-form-urlencoded',
    'Accept': 'text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8',
    'Accept-Language': 'en-US,en;q=0.5',
    'Connection': 'keep-alive',
  };

  static const Map<String, String> jsonHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // Huawei API Endpoints
  static const String huaweiLogin = '/api/system/user_login';
  static const String huaweiStatus = '/api/monitoring/status';
  static const String huaweiDevices = '/api/wlan/host-list';
  static const String huaweiWifiBasic = '/api/wlan/basic-settings';
  static const String huaweiWifiSecurity = '/api/wlan/security-settings';
  static const String huaweiMacFilter = '/api/wlan/mac-filter';
  static const String huaweiReboot = '/api/device/control';
  static const String huaweiToken = '/api/webserver/SesTokInfo';

  // TP-Link API Endpoints
  static const String tplinkLogin = '/cgi-bin/luci/api/xlogin';
  static const String tplinkStatus = '/cgi-bin/luci/admin/status';
  static const String tplinkDevices = '/cgi-bin/luci/admin/dhcp_clients';
  static const String tplinkWifi = '/cgi-bin/luci/admin/wireless';
  static const String tplinkReboot = '/cgi-bin/luci/admin/reboot';

  // FiberHome API Endpoints
  static const String fiberhomeLogin = '/login.cgi';
  static const String fiberhomeStatus = '/status.cgi';
  static const String fiberhomeDevices = '/arp_table.cgi';
  static const String fiberhomeWifi = '/wireless_settings.cgi';

  // Tenda API Endpoints
  static const String tendaLogin = '/login/Auth';
  static const String tendaStatus = '/goform/GetRouterStatus';
  static const String tendaDevices = '/goform/GetOnlineList';
  static const String tendaWifi = '/goform/WifiBasicSet';
  static const String tendaBlacklist = '/goform/SetBlackList';

  // ZTE API Endpoints
  static const String zteLogin = '/webFactor';
  static const String zteStatus = '/getinfo.gch';
  static const String zteDevices = '/net_wlan_client_assoc_table.gch';
  static const String zteWifi = '/net_wlan_basic_settings.gch';
}
