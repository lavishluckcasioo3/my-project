enum WifiEncryption {
  none,
  wep,
  wpaPsk,
  wpa2Psk,
  wpa3,
  mixed,
}

enum WifiBand {
  band2_4GHz,
  band5GHz,
  dual,
}

class WifiInfoModel {
  final String ssid;
  final String? password;
  final WifiEncryption encryption;
  final WifiBand band;
  final int? channel;
  final int? channelWidth; // 20, 40, 80 MHz
  final bool isEnabled;
  final bool isHidden;
  final int? maxClients;
  final int? currentClients;
  final String? bssid;
  final int? signalPower; // dBm or percentage

  // Guest WiFi
  final bool isGuestWifi;
  final String? guestSSID;
  final String? guestPassword;
  final bool guestEnabled;

  WifiInfoModel({
    required this.ssid,
    this.password,
    this.encryption = WifiEncryption.wpa2Psk,
    this.band = WifiBand.band2_4GHz,
    this.channel,
    this.channelWidth,
    this.isEnabled = true,
    this.isHidden = false,
    this.maxClients,
    this.currentClients,
    this.bssid,
    this.signalPower,
    this.isGuestWifi = false,
    this.guestSSID,
    this.guestPassword,
    this.guestEnabled = false,
  });

  WifiInfoModel copyWith({
    String? ssid,
    String? password,
    WifiEncryption? encryption,
    WifiBand? band,
    int? channel,
    int? channelWidth,
    bool? isEnabled,
    bool? isHidden,
    int? maxClients,
    int? currentClients,
    String? bssid,
    int? signalPower,
    bool? isGuestWifi,
    String? guestSSID,
    String? guestPassword,
    bool? guestEnabled,
  }) {
    return WifiInfoModel(
      ssid: ssid ?? this.ssid,
      password: password ?? this.password,
      encryption: encryption ?? this.encryption,
      band: band ?? this.band,
      channel: channel ?? this.channel,
      channelWidth: channelWidth ?? this.channelWidth,
      isEnabled: isEnabled ?? this.isEnabled,
      isHidden: isHidden ?? this.isHidden,
      maxClients: maxClients ?? this.maxClients,
      currentClients: currentClients ?? this.currentClients,
      bssid: bssid ?? this.bssid,
      signalPower: signalPower ?? this.signalPower,
      isGuestWifi: isGuestWifi ?? this.isGuestWifi,
      guestSSID: guestSSID ?? this.guestSSID,
      guestPassword: guestPassword ?? this.guestPassword,
      guestEnabled: guestEnabled ?? this.guestEnabled,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ssid': ssid,
      'password': password,
      'encryption': encryption.name,
      'band': band.name,
      'channel': channel,
      'channelWidth': channelWidth,
      'isEnabled': isEnabled,
      'isHidden': isHidden,
      'maxClients': maxClients,
      'currentClients': currentClients,
      'bssid': bssid,
      'signalPower': signalPower,
      'isGuestWifi': isGuestWifi,
      'guestSSID': guestSSID,
      'guestPassword': guestPassword,
      'guestEnabled': guestEnabled,
    };
  }

  factory WifiInfoModel.fromJson(Map<String, dynamic> json) {
    return WifiInfoModel(
      ssid: json['ssid'] ?? '',
      password: json['password'],
      encryption: WifiEncryption.values.firstWhere(
        (e) => e.name == json['encryption'],
        orElse: () => WifiEncryption.wpa2Psk,
      ),
      band: WifiBand.values.firstWhere(
        (b) => b.name == json['band'],
        orElse: () => WifiBand.band2_4GHz,
      ),
      channel: json['channel'],
      channelWidth: json['channelWidth'],
      isEnabled: json['isEnabled'] ?? true,
      isHidden: json['isHidden'] ?? false,
      maxClients: json['maxClients'],
      currentClients: json['currentClients'],
      bssid: json['bssid'],
      signalPower: json['signalPower'],
      isGuestWifi: json['isGuestWifi'] ?? false,
      guestSSID: json['guestSSID'],
      guestPassword: json['guestPassword'],
      guestEnabled: json['guestEnabled'] ?? false,
    );
  }

  /// Get encryption display name
  String get encryptionName {
    switch (encryption) {
      case WifiEncryption.none:
        return 'Open (No Security)';
      case WifiEncryption.wep:
        return 'WEP';
      case WifiEncryption.wpaPsk:
        return 'WPA-PSK';
      case WifiEncryption.wpa2Psk:
        return 'WPA2-PSK';
      case WifiEncryption.wpa3:
        return 'WPA3';
      case WifiEncryption.mixed:
        return 'WPA/WPA2 Mixed';
    }
  }

  /// Get band display name
  String get bandName {
    switch (band) {
      case WifiBand.band2_4GHz:
        return '2.4 GHz';
      case WifiBand.band5GHz:
        return '5 GHz';
      case WifiBand.dual:
        return 'Dual Band';
    }
  }
}
