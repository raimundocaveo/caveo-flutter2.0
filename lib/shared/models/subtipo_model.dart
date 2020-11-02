import 'package:caveo/shared/models/model.dart';

class Subtipo extends Model {
  String id;
  String createdAt;
  String updatedAt;
  String deletedAt;
  String descricao;
  bool isAtivo;
  String tipo;

  Subtipo(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.deletedAt,
      this.descricao,
      this.isAtivo,
      this.tipo});

  Subtipo.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    descricao = json['descricao'];
    isAtivo = json['is_ativo'];
    tipo = json['tipo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['descricao'] = this.descricao;
    data['is_ativo'] = this.isAtivo;
    data['tipo'] = this.tipo;
    return data;
  }
}
