import 'model.dart';

class BankModel extends Model {
  String id;
  String name;
  String code;

  BankModel.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    name = json['nome'];
    code = json['codigo'];
  }

  @override
  Map<String, dynamic> toJson() {
    final data =  <String, dynamic>{};
    data['nome'] = name;
    data['codigo'] = code;
  }

  BankModel({this.name, this.code});
}
