class AuthUserResponse {
  final String token;
  final String email;
  final String name;
  final String id;

  AuthUserResponse({
    required this.token,
    required this.email,
    required this.name,
    required this.id,
  });
}

class AuthResponse {
  final String token;
  final String email;
  final String name;
  final String id;
  final String avatar;
  final String crm;
  final bool resetPassword;
  final String? refreshToken;

  const AuthResponse(
      {required this.token,
      required this.email,
      required this.name,
      required this.id,
      required this.avatar,
      required this.crm,
      required this.resetPassword,
      required this.refreshToken});

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      token: json['token'],
      email: json['email'],
      name: json['name'],
      avatar: json['avatar'] ?? '',
      crm: json['crm'] ?? '',
      resetPassword: json['resetPassword'] ?? false,
      id: json['id'].toString(),
      refreshToken: json['refreshToken'],
    );
  }
}
