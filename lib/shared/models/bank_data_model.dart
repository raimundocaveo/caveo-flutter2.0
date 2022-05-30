import 'model.dart';

class BankDataModel extends Model{
  String id;
  String banco;
  String agencia;
  String conta;

  BankDataModel({this.id, this.banco, this.agencia, this.conta});

  @override
  BankDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    agencia = json['agencia'];
    banco = json['banco'];
    conta = json['conta'];
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['conta'] = conta;
    data['agencia'] = agencia;
    data['banco'] = banco;
    return data;
  }

  @override
  String toString() {
    return 'BankDataModel{id: $id, banco: $banco, agencia: $agencia, conta: $conta}';
  }
}
