import 'model.dart';

class BankDataModel extends Model{
  String id;
  String bankName;
  String agency;
  String account;
  String bankCode;

  BankDataModel({this.id, this.bankName, this.agency, this.account, this.bankCode});

  @override
  BankDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    agency = json['agencia'];
    bankName = json['banco'];
    account = json['conta'];
    bankCode = json['codigo_banco'];
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['conta'] = account;
    data['agencia'] = agency;
    data['banco'] = bankName;
    data['codigo_banco'] = bankCode;

    return data;
  }
}
