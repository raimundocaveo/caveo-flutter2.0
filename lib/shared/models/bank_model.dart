import 'model.dart';

class BankModel extends Model {
  String? name;
  String? code;

  BankModel.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    name = json['nome'];
    code = json['codigo'];
  }

  @override
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'nome': name,
      'codigo': code,
    };
  }

  BankModel({this.name, this.code});
}
