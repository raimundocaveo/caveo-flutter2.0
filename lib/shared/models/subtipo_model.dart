import '../../support/utils/constants.dart';
import 'model.dart';
import 'tipo_model.dart';

class Subtipo extends BaseType {
  bool? isActive;
  Tipo? type;

  Subtipo({
    required super.description,
    this.isActive,
    this.type,
  });

  @override
  String get iconPath {
    switch (description) {
      case Constants.sixHoursDutyDescription:
        return Constants.icService6Hours;
      case Constants.eigthHoursDutyDescription:
        return Constants.icService8Hours;
      case Constants.halfDutyDescription:
        return Constants.icService12Hours;
      case Constants.sixteenHoursDutyDescription:
        return Constants.icService16Hours;
      case Constants.fullDutyDescription:
        return Constants.icService24Hours;
      default:
        return Constants.icServiceOthers;
    }
  }

  Subtipo.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    isActive = json['isActive'] == 0 ? false : true;
    super.description = json['description'];
    type = json['type'] != null ? Tipo.fromJson(json['type']) : null;
  }

  static List<Subtipo> fromMaps(List<dynamic> subTypeList) {
    return subTypeList.map((invoice) {
      return Subtipo.fromJson(invoice);
    }).toList();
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
