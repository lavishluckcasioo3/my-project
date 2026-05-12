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
  final int? uptime;
  final int? connectedDevices;
  final String? wanIP;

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
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id, 'name': name, 'brand': brand.name,
    'ipAddress': ipAddress, 'macAddress': macAddress,
    'firmwareVersion': firmwareVersion, 'modelName': modelName,
    'status': status.name, 'uptime': uptime, 'wanIP': wanIP,
  };

  factory RouterModel.fromJson(Map<String, dynamic> json) => RouterModel(
    id: json['id'] ?? '',
    name: json['name'] ?? '',
    brand: RouterBrand.values.firstWhere((b) => b.name == json['brand'], orElse: () => RouterBrand.unknown),
    ipAddress: json['ipAddress'] ?? '',
    macAddress: json['macAddress'],
    firmwareVersion: json['firmwareVersion'],
    modelName: json['modelName'],
    status: RouterStatus.values.firstWhere((s) => s.name == json['status'], orElse: () => RouterStatus.offline),
    uptime: json['uptime'],
    wanIP: json['wanIP'],
  );

  String get brandDisplayName {
    switch (brand) {
      case RouterBrand.huawei: return 'Huawei';
      case RouterBrand.tplink: return 'TP-Link';
      case RouterBrand.fiberhome: return 'FiberHome';
      case RouterBrand.tenda: return 'Tenda';
      case RouterBrand.zte: return 'ZTE';
      case RouterBrand.ptcl: return 'PTCL';
      case RouterBrand.unknown: return 'Unknown';
    }
  }

  String get uptimeFormatted {
    if (uptime == null) return 'N/A';
    final hours = uptime! ~/ 3600;
    final minutes = (uptime! % 3600) ~/ 60;
    if (hours > 24) return '${hours ~/ 24}d ${hours % 24}h ${minutes}m';
    return '${hours}h ${minutes}m';
  }
}
