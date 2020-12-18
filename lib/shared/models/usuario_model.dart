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
    data['avatar'] = this.avatar;
    data['crm'] = this.crm;
    data['rg'] = this.rg;
    data['numero_documento'] = this.numeroDocumento;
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
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['password'] = this.password;
    data['url'] = this.url;
    data['username'] = this.username;
    data['email'] = this.email;
    data['is_staff'] = this.isStaff;
    if (this.profile != null) {
      data['profile'] = this.profile.toJson();
    }
    return data;
  }
}
