class Validators {
  Validators._();

  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'Username is required';
    }
    if (value.length < 3) {
      return 'Username must be at least 3 characters';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 4) {
      return 'Password must be at least 4 characters';
    }
    return null;
  }

  static String? validateSSID(String? value) {
    if (value == null || value.isEmpty) {
      return 'SSID is required';
    }
    if (value.length < 1 || value.length > 32) {
      return 'SSID must be between 1-32 characters';
    }
    if (value.contains(RegExp(r'[^\x20-\x7E]'))) {
      return 'SSID contains invalid characters';
    }
    return null;
  }

  static String? validateWifiPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'WiFi password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    if (value.length > 63) {
      return 'Password must be less than 63 characters';
    }
    return null;
  }

  static String? validateIP(String? value) {
    if (value == null || value.isEmpty) {
      return 'IP address is required';
    }
    final ipRegex = RegExp(
      r'^((25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$',
    );
    if (!ipRegex.hasMatch(value)) {
      return 'Invalid IP address format';
    }
    return null;
  }

  static String? validateMAC(String? value) {
    if (value == null || value.isEmpty) {
      return 'MAC address is required';
    }
    final macRegex = RegExp(
      r'^([0-9A-Fa-f]{2}[:-]){5}([0-9A-Fa-f]{2})$',
    );
    if (!macRegex.hasMatch(value)) {
      return 'Invalid MAC address format';
    }
    return null;
  }

  static bool isValidIP(String ip) {
    final ipRegex = RegExp(
      r'^((25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$',
    );
    return ipRegex.hasMatch(ip);
  }

  static bool isValidMAC(String mac) {
    final macRegex = RegExp(
      r'^([0-9A-Fa-f]{2}[:-]){5}([0-9A-Fa-f]{2})$',
    );
    return macRegex.hasMatch(mac);
  }
}
