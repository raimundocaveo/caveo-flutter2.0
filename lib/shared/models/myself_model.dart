// ignore_for_file: public_member_api_docs, sort_constructors_first
import '../../features/nps/model/nps.dart';
import '../../support/utils/constants.dart';
import 'empresa_model.dart';
import 'model.dart';

enum BusinessProfile {
  accountingExchange,
  companyOpening,
  unknown;
}

class Myself extends Model {
  String? userId;
  String? name;
  String? cpf;
  String? email;
  String? crm;
  String? phone;
  String? avatarUrl;
  int? pendingTaxes;
  double? cadastralStatus;
  String? userDocument;
  bool? acceptedTermsOfUse;
  bool? documentsCollected;
  List<Empresa>? enterprises;
  String? balanceOfTheMonthPdf;
  String? urlPdfCadastralStatus;
  bool? hasSubscription;
  bool? hasScheduling;
  String? viewedInformativeDate;
  BusinessProfile? businessProfile;
  Nps? nps;
  bool? isFromSaoPaulo;
  bool? isFaceRecognitionRequired;

  Myself({
    this.name,
    this.cpf,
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
    this.isFromSaoPaulo,
    this.documentsCollected,
    this.hasScheduling,
    this.cadastralStatus,
    this.isFaceRecognitionRequired,
  });

  Myself.fromJson(Map<String, dynamic> json) {
    json['enterprises'] ??= [];
    userId = json['id'].toString();
    crm = json['crm'];
    name = json['name'];
    cpf = json['cpf'];
    phone = json['phone'];
    email = json['email'];
    avatarUrl = json['avatar'];
    pendingTaxes = json['pendingTaxes'];
    userDocument = json['userDocument'];
    documentsCollected = json['documentsCollected'];
    hasScheduling = json['hasScheduling'];
    cadastralStatus = json['enterpriseOpeningProcess'].toDouble();
    balanceOfTheMonthPdf = json['balanceOfTheMonthPdf'];
    acceptedTermsOfUse = json['acceptedTermsOfUse'];
    hasSubscription = json['subscriptionRenewal'];
    hasScheduling =
        json['user_monitored_attribute']['digitalCertificateScheduling'];
    viewedInformativeDate =
        json['user_monitored_attribute']['viewedInformativePjLinkAt'];
    businessProfile = BusinessProfile.values[json['businessProfile'].isEmpty
        ? Constants.defaultCompanyStatus
        : int.parse(json['businessProfile'])];
    enterprises = List<Empresa>.from(
        json['enterprises']?.map((enterprise) => Empresa.fromJson(enterprise)));
    nps = json['nps'] != null ? Nps.fromMap(json['nps']) : null;
    isFromSaoPaulo = json['isFromSaoPaulo'];
    isFaceRecognitionRequired = json['isFaceRecognitionRequired'] ?? false;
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
      'enterprises': List<Map<String, dynamic>>.from(
        enterprises!.map(
          (enterprise) => enterprise.toJson(),
        ),
      ),
      'isFaceRecognitionRequired': isFaceRecognitionRequired,
    };
  }
}
