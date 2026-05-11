enum DeviceStatus {
  online,
  offline,
  blocked,
}

enum DeviceType {
  phone,
  laptop,
  tablet,
  tv,
  iot,
  unknown,
}

class ConnectedDeviceModel {
  final String id;
  final String name;
  final String macAddress;
  final String ipAddress;
  final DeviceStatus status;
  final DeviceType deviceType;
  final String? hostname;
  final int? signalStrength; // dBm
  final String? connectionType; // 2.4GHz or 5GHz
  final DateTime? connectedSince;
  final int? uploadSpeed; // bytes/s
  final int? downloadSpeed; // bytes/s
  final int? totalUpload; // bytes
  final int? totalDownload; // bytes
  final bool isBlocked;

  ConnectedDeviceModel({
    required this.id,
    required this.name,
    required this.macAddress,
    required this.ipAddress,
    this.status = DeviceStatus.online,
    this.deviceType = DeviceType.unknown,
    this.hostname,
    this.signalStrength,
    this.connectionType,
    this.connectedSince,
    this.uploadSpeed,
    this.downloadSpeed,
    this.totalUpload,
    this.totalDownload,
    this.isBlocked = false,
  });

  ConnectedDeviceModel copyWith({
    String? id,
    String? name,
    String? macAddress,
    String? ipAddress,
    DeviceStatus? status,
    DeviceType? deviceType,
    String? hostname,
    int? signalStrength,
    String? connectionType,
    DateTime? connectedSince,
    int? uploadSpeed,
    int? downloadSpeed,
    int? totalUpload,
    int? totalDownload,
    bool? isBlocked,
  }) {
    return ConnectedDeviceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      macAddress: macAddress ?? this.macAddress,
      ipAddress: ipAddress ?? this.ipAddress,
      status: status ?? this.status,
      deviceType: deviceType ?? this.deviceType,
      hostname: hostname ?? this.hostname,
      signalStrength: signalStrength ?? this.signalStrength,
      connectionType: connectionType ?? this.connectionType,
      connectedSince: connectedSince ?? this.connectedSince,
      uploadSpeed: uploadSpeed ?? this.uploadSpeed,
      downloadSpeed: downloadSpeed ?? this.downloadSpeed,
      totalUpload: totalUpload ?? this.totalUpload,
      totalDownload: totalDownload ?? this.totalDownload,
      isBlocked: isBlocked ?? this.isBlocked,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'macAddress': macAddress,
      'ipAddress': ipAddress,
      'status': status.name,
      'deviceType': deviceType.name,
      'hostname': hostname,
      'signalStrength': signalStrength,
      'connectionType': connectionType,
      'connectedSince': connectedSince?.toIso8601String(),
      'uploadSpeed': uploadSpeed,
      'downloadSpeed': downloadSpeed,
      'totalUpload': totalUpload,
      'totalDownload': totalDownload,
      'isBlocked': isBlocked,
    };
  }

  factory ConnectedDeviceModel.fromJson(Map<String, dynamic> json) {
    return ConnectedDeviceModel(
      id: json['id'] ?? json['macAddress'] ?? '',
      name: json['name'] ?? json['hostname'] ?? 'Unknown Device',
      macAddress: json['macAddress'] ?? '',
      ipAddress: json['ipAddress'] ?? '',
      status: DeviceStatus.values.firstWhere(
        (s) => s.name == json['status'],
        orElse: () => DeviceStatus.online,
      ),
      deviceType: DeviceType.values.firstWhere(
        (t) => t.name == json['deviceType'],
        orElse: () => DeviceType.unknown,
      ),
      hostname: json['hostname'],
      signalStrength: json['signalStrength'],
      connectionType: json['connectionType'],
      connectedSince: json['connectedSince'] != null
          ? DateTime.parse(json['connectedSince'])
          : null,
      uploadSpeed: json['uploadSpeed'],
      downloadSpeed: json['downloadSpeed'],
      totalUpload: json['totalUpload'],
      totalDownload: json['totalDownload'],
      isBlocked: json['isBlocked'] ?? false,
    );
  }

  /// Get formatted MAC address
  String get formattedMAC => macAddress.toUpperCase();

  /// Get signal strength label
  String get signalLabel {
    if (signalStrength == null) return 'N/A';
    if (signalStrength! >= -50) return 'Excellent';
    if (signalStrength! >= -60) return 'Good';
    if (signalStrength! >= -70) return 'Fair';
    return 'Weak';
  }

  /// Get formatted data usage
  String get dataUsageFormatted {
    final total = (totalUpload ?? 0) + (totalDownload ?? 0);
    if (total < 1024) return '${total}B';
    if (total < 1024 * 1024) return '${(total / 1024).toStringAsFixed(1)}KB';
    if (total < 1024 * 1024 * 1024) {
      return '${(total / (1024 * 1024)).toStringAsFixed(1)}MB';
    }
    return '${(total / (1024 * 1024 * 1024)).toStringAsFixed(1)}GB';
  }
}
