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

  Map<String, dynamic> toJson() => {
    'username': username, 'password': password,
    'routerIP': routerIP, 'routerBrand': routerBrand,
    'rememberMe': rememberMe,
  };

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
    username: json['username'] ?? '',
    password: json['password'] ?? '',
    routerIP: json['routerIP'] ?? '',
    routerBrand: json['routerBrand'],
    rememberMe: json['rememberMe'] ?? false,
  );

  Map<String, String> toFormData() => {'username': username, 'password': password};
}
