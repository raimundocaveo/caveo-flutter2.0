import 'model.dart';

class BankDataModel extends Model{
  String id;
  String banco;
  String agencia;
  String conta;
  String codigoBanco;


  BankDataModel({this.id, this.banco, this.agencia, this.conta, this.codigoBanco});

  @override
  BankDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    agencia = json['agencia'];
    banco = json['banco'];
    conta = json['conta'];
    codigoBanco = json['codigo_banco'];

  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['conta'] = conta;
    data['agencia'] = agencia;
    data['banco'] = banco;
    data['codigo_banco'] = codigoBanco;

    return data;
  }

  @override
  String toString() {
    return 'BankDataModel{id: $id, banco: $banco, agencia: $agencia, conta: $conta , codigo: $codigoBanco}';
  }
}
