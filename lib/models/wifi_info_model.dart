enum WifiEncryption { none, wep, wpaPsk, wpa2Psk, wpa3, mixed }
enum WifiBand { band2_4GHz, band5GHz, dual }

class WifiInfoModel {
  final String ssid;
  final String? password;
  final WifiEncryption encryption;
  final WifiBand band;
  final int? channel;
  final bool isEnabled;
  final bool isHidden;

  WifiInfoModel({
    required this.ssid,
    this.password,
    this.encryption = WifiEncryption.wpa2Psk,
    this.band = WifiBand.band2_4GHz,
    this.channel,
    this.isEnabled = true,
    this.isHidden = false,
  });

  WifiInfoModel copyWith({
    String? ssid, String? password, WifiEncryption? encryption,
    WifiBand? band, int? channel, bool? isEnabled, bool? isHidden,
  }) {
    return WifiInfoModel(
      ssid: ssid ?? this.ssid,
      password: password ?? this.password,
      encryption: encryption ?? this.encryption,
      band: band ?? this.band,
      channel: channel ?? this.channel,
      isEnabled: isEnabled ?? this.isEnabled,
      isHidden: isHidden ?? this.isHidden,
    );
  }

  String get encryptionName {
    switch (encryption) {
      case WifiEncryption.none: return 'Open';
      case WifiEncryption.wep: return 'WEP';
      case WifiEncryption.wpaPsk: return 'WPA-PSK';
      case WifiEncryption.wpa2Psk: return 'WPA2-PSK';
      case WifiEncryption.wpa3: return 'WPA3';
      case WifiEncryption.mixed: return 'WPA/WPA2 Mixed';
    }
  }

  String get bandName {
    switch (band) {
      case WifiBand.band2_4GHz: return '2.4 GHz';
      case WifiBand.band5GHz: return '5 GHz';
      case WifiBand.dual: return 'Dual Band';
    }
  }
}
