class Validators {
  Validators._();

  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) return 'Username is required';
    if (value.length < 3) return 'Username must be at least 3 characters';
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 4) return 'Password must be at least 4 characters';
    return null;
  }

  static String? validateSSID(String? value) {
    if (value == null || value.isEmpty) return 'SSID is required';
    if (value.length > 32) return 'SSID must be under 32 characters';
    return null;
  }

  static String? validateWifiPassword(String? value) {
    if (value == null || value.isEmpty) return 'WiFi password is required';
    if (value.length < 8) return 'Must be at least 8 characters';
    if (value.length > 63) return 'Must be under 63 characters';
    return null;
  }

  static String? validateIP(String? value) {
    if (value == null || value.isEmpty) return 'IP is required';
    final ipRegex = RegExp(r'^((25[0-5]|2[0-4]\d|[01]?\d\d?)\.){3}(25[0-5]|2[0-4]\d|[01]?\d\d?)$');
    if (!ipRegex.hasMatch(value)) return 'Invalid IP format';
    return null;
  }

  static bool isValidIP(String ip) {
    final ipRegex = RegExp(r'^((25[0-5]|2[0-4]\d|[01]?\d\d?)\.){3}(25[0-5]|2[0-4]\d|[01]?\d\d?)$');
    return ipRegex.hasMatch(ip);
  }
}
