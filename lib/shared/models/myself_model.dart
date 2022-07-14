import '../utils/string_utils.dart';
import 'empresa_model.dart';
import 'model.dart';
import 'usuario_model.dart';

class Myself extends Model {
  String firstName;
  String lastName;
  String username;
  String email;
  String phoneNumber;
  String contadorTributosPendentes;
  UsuarioPerfil profile;
  Empresa empresa;
  String userDocument;
  String enterpriseDocument;

  Myself(
      {this.firstName,
      this.lastName,
      this.username,
      this.email,
      this.profile,
      this.empresa,
      this.userDocument,
      this.enterpriseDocument});

  Myself.fromJson(Map<String, dynamic> json) {
    firstName = StringUtils.capitalize(json['first_name']);
    lastName = json['last_name'];
    username = json['username'];
    phoneNumber = json['telefone'];
    contadorTributosPendentes = json['tributos_pendentes'].toString();
    email = json['email'];
    userDocument = json['userDocument'];
    enterpriseDocument = json['empresa']['enterpriseDocument'];
    profile = json['profile'] != null ? UsuarioPerfil.fromJson(json['profile']) : null;
    empresa = json['empresa'] != null ? Empresa.fromJson(json['empresa']) : null;
  }

  @override
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['tributos_pendentes'] = contadorTributosPendentes;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['telefone'] = phoneNumber;
    data['username'] = username;
    data['email'] = email;
    data['profile'] = profile;
    data['userDocument'] = userDocument;
    data['enterpriseDocument'] = enterpriseDocument;
    if (empresa != null) {
      data['empresa'] = empresa.toJson();
    }
    return data;
  }

  @override
  String toString() {
    return '''Myself(firstName: $firstName,contador: $contadorTributosPendentes, lastName: $lastName, username: $username, email: $email, profile: $profile, empresa: $empresa)''';
  }
}
