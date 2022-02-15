import 'package:caveo/shared/models/model.dart';

class UsuarioPerfil extends Model {
  String avatar;
  String crm;
  String rg;
  String numeroDocumento;

  UsuarioPerfil({this.avatar, this.crm, this.rg, this.numeroDocumento});

  UsuarioPerfil.fromJson(Map<String, dynamic> json) {
    avatar = json['avatar'];
    crm = json['crm'];
    rg = json['rg'];
    numeroDocumento = json['numero_documento'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['avatar'] = avatar;
    data['crm'] = crm;
    data['rg'] = rg;
    data['numero_documento'] = numeroDocumento;
    return data;
  }
}

class Usuario {
  String firstName;
  String lastName;
  String password;
  String url;
  String username;
  String email;
  bool isStaff;
  UsuarioPerfil profile;

  Usuario(
      {this.firstName,
      this.lastName,
      this.password,
      this.url,
      this.username,
      this.email,
      this.isStaff,
      this.profile});

  Usuario.fromJson(Map<String, dynamic> json) {
    firstName = json['first_name'];
    lastName = json['last_name'];
    password = json['password'];
    url = json['url'];
    username = json['username'];
    email = json['email'];
    isStaff = json['is_staff'];
    profile = json['profile'] != null
        ? new UsuarioPerfil.fromJson(json['profile'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['password'] = password;
    data['url'] = url;
    data['username'] = username;
    data['email'] = email;
    data['is_staff'] = isStaff;
    if (profile != null) {
      data['profile'] = profile.toJson();
    }
    return data;
  }
}
