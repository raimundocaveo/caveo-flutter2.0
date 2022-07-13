import 'model.dart';

class Tributo extends Model {
  String month;
  String value;
  String year;
  String billCode;
  String deadline;
  String issuer;
  String file;
  bool isEnterprisePaymentVerified;

  Tributo.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    month = json['month'];
    year = json['year'];
    value = json['value'].toString();
    issuer = json['issuer'];
    file = json['file'];
    deadline = json['deadline'];
    billCode = json['billCode'];
    isEnterprisePaymentVerified = json['enterprisePaymentVerified'];
  }

  @override
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'month': month,
      'year': year,
      'value': value,
      'issuer': issuer,
      'file': file,
      'deadline': deadline,
      'billCode': billCode,
      'enterprisePaymentVerified': isEnterprisePaymentVerified,
    };
  }
}
