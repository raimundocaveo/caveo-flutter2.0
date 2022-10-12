import 'model.dart';

class Tipo extends Model {
  @override
  String? id;
  String? description;
  String? personKind;
  bool? isActive;

  Tipo({
    this.id,
    this.description,
    this.personKind,
    this.isActive,
  });

  Tipo.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    personKind = json['personKind'];
    description = json['description'];
    isActive = json['isActive'] == 0 ? false : true;
  }

  @override
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'description': description,
      'personKind': personKind,
      'isActive': isActive,
    };
  }
}
