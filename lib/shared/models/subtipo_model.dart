import 'model.dart';
import 'tipo_model.dart';

class Subtipo extends Model {
  String? description;
  bool? isActive;
  Tipo? type;

  Subtipo({
    this.description,
    this.isActive,
    this.type,
  });

  Subtipo.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    isActive = json['isActive'] == 0 ? false : true;
    description = json['description'];
    type = json['type'] != null ? Tipo.fromJson(json['type']) : null;
  }

  @override
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['description'] = description;
    data['isActive'] = isActive;
    data['type'] = type;
    return data;
  }

  @override
  String toString() {
    return 'Subtipo(id: $id, descricao: $description, isAtivo: $isActive, tipo: $type)';
  }
}
