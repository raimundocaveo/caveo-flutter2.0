import 'package:caveo/shared/models/model.dart';

class FormaRecebimento extends Model {
  String id;
  String createdAt;
  String updatedAt;
  Null deletedAt;
  String nome;
  Null icone;

  FormaRecebimento(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.nome,
      this.icone});

  FormaRecebimento.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    nome = json['nome'];
    icone = json['icone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['nome'] = this.nome;
    data['icone'] = this.icone;
    return data;
  }
}