import 'model.dart';
import 'tipo_model.dart';

class Subtipo extends Model {
  String id;
  String icone;
  String descricao;
  bool isAtivo;
  Tipo tipo;

  Subtipo({this.id, this.icone, this.descricao, this.isAtivo, this.tipo});

  Subtipo.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    icone = json['icone'];
    descricao = json['descricao'];
    isAtivo = json['is_ativo'] == 1 ? true : false;
    tipo = json['tipo'] != null ?  Tipo.fromJson(json['tipo']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  Map<String, dynamic>();
    data['id'] = id;
    data['icone'] = icone;
    data['descricao'] = descricao;
    data['is_ativo'] = isAtivo;
    data['tipo'] = tipo;
    return data;
  }

  @override
  String toString() {
    return 'Subtipo(id: $id, createdAt: $icone,descricao: $descricao, isAtivo: $isAtivo, tipo: $tipo)';
  }
}
