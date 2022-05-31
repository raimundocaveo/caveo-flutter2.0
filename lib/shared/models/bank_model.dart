import 'model.dart';

class BankModel extends Model {
  String id;
  String nome;
  String codigo;

  BankModel.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    nome = json['nome'];
    codigo = json['codigo'];
  }

  @override
  Map<String, dynamic> toJson() {
    final data =  <String, dynamic>{};
    data['nome'] = nome;
    data['codigo'] = codigo;
  }

  BankModel({this.nome, this.codigo});
}
