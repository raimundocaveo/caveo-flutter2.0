import 'package:caveo/shared/models/empresa_model.dart';
import 'package:caveo/shared/models/model.dart';

class Myself extends Model {
  String firstName;
  String lastName;
  String username;
  String email;
  Null profile;
  Empresa empresa;

  Myself(
      {this.firstName,
      this.lastName,
      this.username,
      this.email,
      this.profile,
      this.empresa});

  Myself.fromJson(Map<String, dynamic> json) {
    firstName = json['first_name'];
    lastName = json['last_name'];
    username = json['username'];
    email = json['email'];
    profile = json['profile'];
    empresa =
        json['empresa'] != null ? new Empresa.fromJson(json['empresa']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['username'] = this.username;
    data['email'] = this.email;
    data['profile'] = this.profile;
    if (this.empresa != null) {
      data['empresa'] = this.empresa.toJson();
    }
    return data;
  }
}
