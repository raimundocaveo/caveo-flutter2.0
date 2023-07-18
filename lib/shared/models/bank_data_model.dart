import 'model.dart';

class BankDataModel extends Model {
  @override
  String? id;
  String? bankName;
  String? agency;
  String? account;
  String? bankCode;

  BankDataModel({
    this.id,
    this.bankName,
    this.agency,
    this.account,
    this.bankCode,
  });

  @override
  BankDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    agency = json['agency'];
    bankName = json['bank'];
    account = json['account'];
    bankCode = json['bankCode'];
  }

  @override
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'bank': bankName,
      'agency': agency,
      'account': account,
      'bankCode': bankCode,
    };
  }
}
