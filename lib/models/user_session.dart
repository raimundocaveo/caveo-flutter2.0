class UserSession {
  String? userId;
  String? name;
  String? email;
  String? avatar;
  String? crm;
  String token;
  bool resetPassword;

  UserSession.fromMap(Map<String, dynamic> map)
      : crm = map['crm'],
        name = map['name'],
        avatar = map['avatar'],
        email = map['email'],
        token = map['token'],
        userId = map['id'].toString(),
        resetPassword = map['resetPassword'] ?? false;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crm': crm,
      'name': name,
      'email': email,
      'token': token,
      'userId': userId,
      'avatar': avatar,
      'resetPassword': resetPassword,
    };
  }
}
