class RouterIPs {
  RouterIPs._();

  // Default Gateway IPs for different router brands
  static const List<String> huaweiIPs = [
    '192.168.1.1',
    '192.168.100.1',
    '192.168.8.1',
    '192.168.18.1',
  ];

  static const List<String> tplinkIPs = [
    '192.168.0.1',
    '192.168.1.1',
    'tplinkwifi.net',
    'tplogin.cn',
  ];

  static const List<String> fiberhomeIPs = [
    '192.168.1.1',
    '192.168.2.1',
    '10.0.0.1',
  ];

  static const List<String> tendaIPs = [
    '192.168.0.1',
    '192.168.1.1',
    'tendawifi.com',
  ];

  static const List<String> zteIPs = [
    '192.168.1.1',
    '192.168.0.1',
    '192.168.100.1',
  ];

  static const List<String> ptclIPs = [
    '192.168.1.1',
    '192.168.10.1',
    '10.0.0.1',
    '192.168.100.1',
  ];

  // Common default gateway IPs to scan
  static const List<String> commonGateways = [
    '192.168.0.1',
    '192.168.1.1',
    '192.168.2.1',
    '192.168.8.1',
    '192.168.10.1',
    '192.168.18.1',
    '192.168.100.1',
    '10.0.0.1',
    '10.0.0.138',
    '10.1.1.1',
  ];

  // Default credentials (for display purposes)
  static const Map<String, Map<String, String>> defaultCredentials = {
    'huawei': {'username': 'admin', 'password': 'admin'},
    'tplink': {'username': 'admin', 'password': 'admin'},
    'fiberhome': {'username': 'admin', 'password': 'admin'},
    'tenda': {'username': 'admin', 'password': 'admin'},
    'zte': {'username': 'admin', 'password': 'admin'},
    'ptcl': {'username': 'admin', 'password': 'admin'},
  };

  // Router login paths
  static const Map<String, String> loginPaths = {
    'huawei': '/api/system/user_login',
    'tplink': '/cgi-bin/luci',
    'fiberhome': '/login.cgi',
    'tenda': '/login/Auth',
    'zte': '/webFactor',
    'ptcl': '/login.cgi',
  };

  // Router info paths
  static const Map<String, String> infoPaths = {
    'huawei': '/api/monitoring/status',
    'tplink': '/cgi-bin/luci/admin/status',
    'fiberhome': '/status.cgi',
    'tenda': '/goform/GetRouterStatus',
    'zte': '/getinfo.gch',
    'ptcl': '/status.cgi',
  };
}
