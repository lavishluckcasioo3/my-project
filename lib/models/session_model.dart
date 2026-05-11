enum SessionStatus {
  active,
  expired,
  invalid,
  disconnected,
}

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
    String? sessionId,
    String? token,
    String? routerIP,
    String? routerBrand,
    String? username,
    DateTime? createdAt,
    DateTime? expiresAt,
    SessionStatus? status,
    Map<String, String>? cookies,
    Map<String, String>? headers,
  }) {
    return SessionModel(
      sessionId: sessionId ?? this.sessionId,
      token: token ?? this.token,
      routerIP: routerIP ?? this.routerIP,
      routerBrand: routerBrand ?? this.routerBrand,
      username: username ?? this.username,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      status: status ?? this.status,
      cookies: cookies ?? this.cookies,
      headers: headers ?? this.headers,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sessionId': sessionId,
      'token': token,
      'routerIP': routerIP,
      'routerBrand': routerBrand,
      'username': username,
      'createdAt': createdAt.toIso8601String(),
      'expiresAt': expiresAt?.toIso8601String(),
      'status': status.name,
      'cookies': cookies,
      'headers': headers,
    };
  }

  factory SessionModel.fromJson(Map<String, dynamic> json) {
    return SessionModel(
      sessionId: json['sessionId'] ?? '',
      token: json['token'] ?? '',
      routerIP: json['routerIP'] ?? '',
      routerBrand: json['routerBrand'] ?? '',
      username: json['username'] ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      expiresAt: json['expiresAt'] != null
          ? DateTime.parse(json['expiresAt'])
          : null,
      status: SessionStatus.values.firstWhere(
        (s) => s.name == json['status'],
        orElse: () => SessionStatus.active,
      ),
      cookies: json['cookies'] != null
          ? Map<String, String>.from(json['cookies'])
          : null,
      headers: json['headers'] != null
          ? Map<String, String>.from(json['headers'])
          : null,
    );
  }

  /// Check if session is expired
  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }

  /// Check if session is valid
  bool get isValid {
    return status == SessionStatus.active && !isExpired && token.isNotEmpty;
  }

  /// Get time remaining in session
  Duration? get timeRemaining {
    if (expiresAt == null) return null;
    final remaining = expiresAt!.difference(DateTime.now());
    return remaining.isNegative ? Duration.zero : remaining;
  }

  /// Get session age
  Duration get age => DateTime.now().difference(createdAt);
}
