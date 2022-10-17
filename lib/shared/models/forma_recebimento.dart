// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'model.dart';

class FormaRecebimento extends Model {
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? nome;
  String? icone;

  FormaRecebimento({
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.nome,
    this.icone,
  });

  FormaRecebimento.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deleted_at'];
    nome = json['nome'];
    icone = json['icone'];
  }

  @override
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['deleted_at'] = deletedAt;
    data['nome'] = nome;
    data['icone'] = icone;
    return data;
  }
}
