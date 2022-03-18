import '../model.dart';

class SugestaoServico{

  int id;
  String name;

  SugestaoServico(this.id, this.name);


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = id;
    data['name'] = name;
  }

  SugestaoServico.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'].toString();

  }





}