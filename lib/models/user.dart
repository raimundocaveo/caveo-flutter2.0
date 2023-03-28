class User {
  String? name;
  String? email;
  String? crm;
  String? token;
  String? phone;

  User.fromMap(Map<String, dynamic> map)
      : name = map['name'],
        email = map['email'],
        token = map['token'],
        crm = map['crm'],
        phone = map['phone'];

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'email': email,
      'phone': phone,
      'token': token,
      'crm': crm,
    };
  }
}
