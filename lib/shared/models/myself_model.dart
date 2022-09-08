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
  String balanceOfTheMonthPdf;
  String userDocument;
  String urlPdfCadastralStatus;

  Myself({this.name, this.email, this.enterprises});

  Myself.fromJson(Map<String, dynamic> json) {
    json['enterprises'] ??= [];

    crm = json['crm'];
    name = json['name'];
    phone = json['phone'];
    email = json['email'];
    avatarUrl = json['avatar'];
    pendingTaxes = json['pendingTaxes'];
    userDocument = json['userDocument'];
    balanceOfTheMonthPdf = json['balanceOfTheMonthPdf'];
    urlPdfCadastralStatus = json['enterpriseOpeningProcessPdf'];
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
      'userDocument': userDocument,
      'enterprises': List<Map<String, dynamic>>.from(enterprises.map((enterprise) => enterprise.toJson())),
    };
  }
}
