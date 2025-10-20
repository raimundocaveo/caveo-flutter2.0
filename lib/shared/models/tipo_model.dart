import '../../support/utils/constants.dart';
import 'model.dart';

class Tipo extends BaseType {
  String? _id;
  @override
  String? get id => _id;
  @override
  set id(String? value) => _id = value;

  String? personKind;
  bool? isActive;

  Tipo({
  String? id,
    super.description,
    this.personKind,
    this.isActive,
  }) {
    this.id = id;
  }

  static List<Tipo> fromMaps(List<dynamic> typeServiceList) {
    return typeServiceList.map((invoice) {
      return Tipo.fromJson(invoice);
    }).toList();
  }

  @override
  String get iconPath {
    switch (description) {
      case Constants.healthInsuranceDescription:
        return Constants.icServiceHealthInsurance;
      case Constants.particularDescription:
        return Constants.icServiceParticular;
      case Constants.dutyDescription:
        return Constants.icServiceDuty;
      default:
        return Constants.icServiceOthers;
    }
  }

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
