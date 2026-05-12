enum DeviceStatus { online, offline, blocked }
enum DeviceType { phone, laptop, tablet, tv, iot, unknown }

class ConnectedDeviceModel {
  final String id;
  final String name;
  final String macAddress;
  final String ipAddress;
  final DeviceStatus status;
  final DeviceType deviceType;
  final String? hostname;
  final int? signalStrength;
  final String? connectionType;
  final DateTime? connectedSince;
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
    this.isBlocked = false,
  });

  ConnectedDeviceModel copyWith({
    String? id, String? name, String? macAddress, String? ipAddress,
    DeviceStatus? status, DeviceType? deviceType, bool? isBlocked,
  }) {
    return ConnectedDeviceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      macAddress: macAddress ?? this.macAddress,
      ipAddress: ipAddress ?? this.ipAddress,
      status: status ?? this.status,
      deviceType: deviceType ?? this.deviceType,
      hostname: hostname,
      signalStrength: signalStrength,
      connectionType: connectionType,
      connectedSince: connectedSince,
      isBlocked: isBlocked ?? this.isBlocked,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id, 'name': name, 'macAddress': macAddress, 'ipAddress': ipAddress,
    'status': status.name, 'deviceType': deviceType.name, 'isBlocked': isBlocked,
  };

  factory ConnectedDeviceModel.fromJson(Map<String, dynamic> json) => ConnectedDeviceModel(
    id: json['id'] ?? json['macAddress'] ?? '',
    name: json['name'] ?? json['hostname'] ?? 'Unknown Device',
    macAddress: json['macAddress'] ?? '',
    ipAddress: json['ipAddress'] ?? '',
    status: DeviceStatus.values.firstWhere((s) => s.name == json['status'], orElse: () => DeviceStatus.online),
    deviceType: DeviceType.values.firstWhere((t) => t.name == json['deviceType'], orElse: () => DeviceType.unknown),
    isBlocked: json['isBlocked'] ?? false,
  );

  String get formattedMAC => macAddress.toUpperCase();
}
