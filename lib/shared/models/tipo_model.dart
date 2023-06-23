import '../../support/utils/constants.dart';
import 'model.dart';

class Tipo extends BaseType {
  @override
  String? id;

  String? personKind;
  bool? isActive;

  Tipo({
    this.id,
    super.description,
    this.personKind,
    this.isActive,
  });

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
      case Constants.othersDescription:
        return Constants.icServiceDuty;
      case Constants.sixHoursDutyDescription:
        return Constants.icService6Hours;
      case Constants.halfDutyDescription:
        return Constants.icService12Hours;
      case Constants.fullDutyDescription:
        return Constants.icService24Hours;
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
