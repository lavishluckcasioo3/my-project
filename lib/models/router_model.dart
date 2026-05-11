enum RouterBrand {
  huawei,
  tplink,
  fiberhome,
  tenda,
  zte,
  ptcl,
  unknown,
}

enum RouterStatus {
  online,
  offline,
  connecting,
  error,
}

class RouterModel {
  final String id;
  final String name;
  final RouterBrand brand;
  final String ipAddress;
  final String? macAddress;
  final String? firmwareVersion;
  final String? modelName;
  final RouterStatus status;
  final DateTime? lastConnected;
  final int? uptime; // in seconds
  final int? connectedDevices;
  final String? wanIP;
  final String? lanIP;

  RouterModel({
    required this.id,
    required this.name,
    required this.brand,
    required this.ipAddress,
    this.macAddress,
    this.firmwareVersion,
    this.modelName,
    this.status = RouterStatus.offline,
    this.lastConnected,
    this.uptime,
    this.connectedDevices,
    this.wanIP,
    this.lanIP,
  });

  RouterModel copyWith({
    String? id,
    String? name,
    RouterBrand? brand,
    String? ipAddress,
    String? macAddress,
    String? firmwareVersion,
    String? modelName,
    RouterStatus? status,
    DateTime? lastConnected,
    int? uptime,
    int? connectedDevices,
    String? wanIP,
    String? lanIP,
  }) {
    return RouterModel(
      id: id ?? this.id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      ipAddress: ipAddress ?? this.ipAddress,
      macAddress: macAddress ?? this.macAddress,
      firmwareVersion: firmwareVersion ?? this.firmwareVersion,
      modelName: modelName ?? this.modelName,
      status: status ?? this.status,
      lastConnected: lastConnected ?? this.lastConnected,
      uptime: uptime ?? this.uptime,
      connectedDevices: connectedDevices ?? this.connectedDevices,
      wanIP: wanIP ?? this.wanIP,
      lanIP: lanIP ?? this.lanIP,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'brand': brand.name,
      'ipAddress': ipAddress,
      'macAddress': macAddress,
      'firmwareVersion': firmwareVersion,
      'modelName': modelName,
      'status': status.name,
      'lastConnected': lastConnected?.toIso8601String(),
      'uptime': uptime,
      'connectedDevices': connectedDevices,
      'wanIP': wanIP,
      'lanIP': lanIP,
    };
  }

  factory RouterModel.fromJson(Map<String, dynamic> json) {
    return RouterModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      brand: RouterBrand.values.firstWhere(
        (b) => b.name == json['brand'],
        orElse: () => RouterBrand.unknown,
      ),
      ipAddress: json['ipAddress'] ?? '',
      macAddress: json['macAddress'],
      firmwareVersion: json['firmwareVersion'],
      modelName: json['modelName'],
      status: RouterStatus.values.firstWhere(
        (s) => s.name == json['status'],
        orElse: () => RouterStatus.offline,
      ),
      lastConnected: json['lastConnected'] != null
          ? DateTime.parse(json['lastConnected'])
          : null,
      uptime: json['uptime'],
      connectedDevices: json['connectedDevices'],
      wanIP: json['wanIP'],
      lanIP: json['lanIP'],
    );
  }

  /// Get brand display name
  String get brandDisplayName {
    switch (brand) {
      case RouterBrand.huawei:
        return 'Huawei';
      case RouterBrand.tplink:
        return 'TP-Link';
      case RouterBrand.fiberhome:
        return 'FiberHome';
      case RouterBrand.tenda:
        return 'Tenda';
      case RouterBrand.zte:
        return 'ZTE';
      case RouterBrand.ptcl:
        return 'PTCL';
      case RouterBrand.unknown:
        return 'Unknown';
    }
  }

  /// Get uptime as formatted string
  String get uptimeFormatted {
    if (uptime == null) return 'N/A';
    final hours = uptime! ~/ 3600;
    final minutes = (uptime! % 3600) ~/ 60;
    if (hours > 24) {
      final days = hours ~/ 24;
      return '${days}d ${hours % 24}h ${minutes}m';
    }
    return '${hours}h ${minutes}m';
  }
}
