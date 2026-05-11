class LoginModel {
  final String username;
  final String password;
  final String routerIP;
  final String? routerBrand;
  final bool rememberMe;
  final DateTime? loginTime;

  LoginModel({
    required this.username,
    required this.password,
    required this.routerIP,
    this.routerBrand,
    this.rememberMe = false,
    this.loginTime,
  });

  LoginModel copyWith({
    String? username,
    String? password,
    String? routerIP,
    String? routerBrand,
    bool? rememberMe,
    DateTime? loginTime,
  }) {
    return LoginModel(
      username: username ?? this.username,
      password: password ?? this.password,
      routerIP: routerIP ?? this.routerIP,
      routerBrand: routerBrand ?? this.routerBrand,
      rememberMe: rememberMe ?? this.rememberMe,
      loginTime: loginTime ?? this.loginTime,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'password': password,
      'routerIP': routerIP,
      'routerBrand': routerBrand,
      'rememberMe': rememberMe,
      'loginTime': loginTime?.toIso8601String(),
    };
  }

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      username: json['username'] ?? '',
      password: json['password'] ?? '',
      routerIP: json['routerIP'] ?? '',
      routerBrand: json['routerBrand'],
      rememberMe: json['rememberMe'] ?? false,
      loginTime: json['loginTime'] != null
          ? DateTime.parse(json['loginTime'])
          : null,
    );
  }

  /// Create login form data for URL-encoded POST
  Map<String, String> toFormData() {
    return {
      'username': username,
      'password': password,
    };
  }
}
