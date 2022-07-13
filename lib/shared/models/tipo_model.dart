import 'model.dart';

class Tipo extends Model {
  @override
  String id;
  String description;
  String personKind;
  bool isActive;

  Tipo({
    this.id,
    this.description,
    this.personKind,
    this.isActive,
  });

  Tipo.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    isActive = json['isActive'];
    description = json['description'];
    personKind = json['personKind'];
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
