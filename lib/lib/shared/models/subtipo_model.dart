import 'package:caveo/shared/models/model.dart';
import 'package:caveo/shared/models/tipo_model.dart';

class Subtipo extends Model {
  String id;
  String createdAt;
  String updatedAt;
  String deletedAt;
  String descricao;
  bool isAtivo;
  Tipo tipo;

  Subtipo({this.id, this.createdAt, this.updatedAt, this.deletedAt, this.descricao, this.isAtivo, this.tipo});

  Subtipo.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    descricao = json['descricao'];
    isAtivo = json['is_ativo'] == 1 ? true : false;
    tipo = json['tipo'] != null ? new Tipo.fromJson(json['tipo']) : null;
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

  @override
  String toString() {
    return 'Subtipo(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt, descricao: $descricao, isAtivo: $isAtivo, tipo: $tipo)';
  }
}
