enum SessionStatus { active, expired, invalid, disconnected }

class SessionModel {
  final String sessionId;
  final String token;
  final String routerIP;
  final String routerBrand;
  final String username;
  final DateTime createdAt;
  final DateTime? expiresAt;
  final SessionStatus status;
  final Map<String, String>? cookies;
  final Map<String, String>? headers;

  SessionModel({
    required this.sessionId,
    required this.token,
    required this.routerIP,
    required this.routerBrand,
    required this.username,
    required this.createdAt,
    this.expiresAt,
    this.status = SessionStatus.active,
    this.cookies,
    this.headers,
  });

  SessionModel copyWith({
    String? token, DateTime? expiresAt, SessionStatus? status,
    Map<String, String>? cookies, Map<String, String>? headers,
  }) {
    return SessionModel(
      sessionId: sessionId, token: token ?? this.token,
      routerIP: routerIP, routerBrand: routerBrand, username: username,
      createdAt: createdAt, expiresAt: expiresAt ?? this.expiresAt,
      status: status ?? this.status, cookies: cookies ?? this.cookies,
      headers: headers ?? this.headers,
    );
  }

  Map<String, dynamic> toJson() => {
    'sessionId': sessionId, 'token': token, 'routerIP': routerIP,
    'routerBrand': routerBrand, 'username': username,
    'createdAt': createdAt.toIso8601String(),
    'expiresAt': expiresAt?.toIso8601String(),
    'status': status.name, 'cookies': cookies, 'headers': headers,
  };

  factory SessionModel.fromJson(Map<String, dynamic> json) => SessionModel(
    sessionId: json['sessionId'] ?? '',
    token: json['token'] ?? '',
    routerIP: json['routerIP'] ?? '',
    routerBrand: json['routerBrand'] ?? '',
    username: json['username'] ?? '',
    createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime.now(),
    expiresAt: json['expiresAt'] != null ? DateTime.parse(json['expiresAt']) : null,
    status: SessionStatus.values.firstWhere((s) => s.name == json['status'], orElse: () => SessionStatus.active),
    cookies: json['cookies'] != null ? Map<String, String>.from(json['cookies']) : null,
    headers: json['headers'] != null ? Map<String, String>.from(json['headers']) : null,
  );

  bool get isExpired => expiresAt != null && DateTime.now().isAfter(expiresAt!);
  bool get isValid => status == SessionStatus.active && !isExpired && token.isNotEmpty;
}
