import 'empresa_model.dart';
import 'model.dart';

class Myself extends Model {
  String crm;
  String name;
  String email;
  String phone;
  String avatarUrl;
  int pendingTaxes;
  List<Empresa> enterprises;

  Myself({this.name, this.email, this.enterprises});

  Myself.fromJson(Map<String, dynamic> json) {
    json['enterprises'] ??= [];

    crm = json['crm'];
    name = json['name'];
    phone = json['phone'];
    email = json['email'];
    avatarUrl = json['avatar'];
    pendingTaxes = json['pendingTaxes'];
    enterprises = List<Empresa>.from(json['enterprises']?.map((enterprise) => Empresa.fromJson(enterprise)));
  }

  @override
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'crm': crm,
      'name': name,
      'phone': phone,
      'email': email,
      'avatarUrl': avatarUrl,
      'pendingTaxes': pendingTaxes,
      'enterprises': List<Map<String, dynamic>>.from(enterprises.map((enterprise) => enterprise.toJson())),
    };
  }
}
