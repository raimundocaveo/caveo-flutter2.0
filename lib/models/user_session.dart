class UserSession {
  String? id;
  String? userId;
  String? name;
  String? email;
  String? avatar;
  String? crm;
  String token;
  bool resetPassword;
  String? refreshToken;

  UserSession.fromMap(Map<String, dynamic> map)
      : crm = map['crm'],
        name = map['name'],
        avatar = map['avatar'],
        email = map['email'],
        token = map['token'],
        userId = map['userId'] ?? map['id'],
        id = map['userId'] ?? map['id'],
        refreshToken = map['refreshToken'],
        resetPassword = map['resetPassword'] ?? false;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crm': crm,
      'name': name,
      'email': email,
      'token': token,
      'userId': userId,
      'id': id,
      'avatar': avatar,
      'resetPassword': resetPassword,
      'refreshToken': refreshToken,
    };
  }
}
