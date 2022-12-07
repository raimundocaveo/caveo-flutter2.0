// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'empresa_model.dart';
import 'model.dart';

class Myself extends Model {
  String? name;
  String? email;
  String? crm;
  String? phone;
  String? avatarUrl;
  int? pendingTaxes;
  int? cadastralStatus;
  String? userDocument;
  bool? acceptedTermsOfUse;
  List<Empresa>? enterprises;
  String? balanceOfTheMonthPdf;
  String? urlPdfCadastralStatus;

  Myself({
    this.name,
    this.email,
    this.crm,
    this.phone,
    this.avatarUrl,
    this.acceptedTermsOfUse,
    this.pendingTaxes,
    this.enterprises,
    this.balanceOfTheMonthPdf,
    this.userDocument,
    this.urlPdfCadastralStatus,
  });

  Myself.fromJson(Map<String, dynamic> json) {
    json['enterprises'] ??= [];

    crm = json['crm'];
    name = json['name'];
    phone = json['phone'];
    email = json['email'];
    avatarUrl = json['avatar'];
    pendingTaxes = json['pendingTaxes'];
    userDocument = json['userDocument'];
    cadastralStatus = json['enterpriseOpeningProcess'];
    balanceOfTheMonthPdf = json['balanceOfTheMonthPdf'];
    //acceptedTermsOfUse = json['acceptedTermsOfUse'] == 0 ? false : true;
    acceptedTermsOfUse = false;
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
      'acceptedTermsOfUse': acceptedTermsOfUse,
      'enterprises': List<Map<String, dynamic>>.from(enterprises!.map((enterprise) => enterprise.toJson())),
    };
  }
}
