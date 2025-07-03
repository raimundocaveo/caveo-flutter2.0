final class User {
  final String name;
  final String email;

  User({
    required this.name,
    required this.email,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'],
      email: json['email'],
    );
  }
}

base class NotLoggedUser extends User {
  NotLoggedUser({
    required String name,
    required String email,
  }) : super(name: name, email: email);
}

base class LoggedUser extends User {
  final String id;
  final String token;
  final String? refreshToken;
  final String avatar;
  final String crm;
  final bool resetPassword;

  LoggedUser({
    required this.id,
    required String name,
    required String email,
    required this.token,
    required this.avatar,
    required this.resetPassword,
    required this.refreshToken,
    this.crm = '',
  }) : super(name: name, email: email);

  factory LoggedUser.fromJson(Map<String, dynamic> json) {
    return LoggedUser(
        id: json['id'],
        name: json['name'],
        email: json['email'],
        token: json['token'],
        avatar: json['avatar'] ?? '',
        crm: json['crm'] ?? '',
        resetPassword: json['resetPassword'] ?? false,
        refreshToken: json['refreshToken']);
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'refreshToken': refreshToken,
      'email': email,
      'name': name,
      'id': id,
      'avatar': avatar,
      'crm': crm,
      'resetPassword': resetPassword,
    };
  }
}

class TokenPair {
  final String? token;
  final String? refreshToken;

  const TokenPair({
    required this.token,
    required this.refreshToken,
  });

  factory TokenPair.fromLoggedUser(LoggedUser user) => TokenPair(
        token: user.token,
        refreshToken: user.refreshToken,
      );
}

extension LoggedUserExtension on LoggedUser {
  TokenPair get tokenPair => TokenPair(
        token: token,
        refreshToken: refreshToken,
      );
}
