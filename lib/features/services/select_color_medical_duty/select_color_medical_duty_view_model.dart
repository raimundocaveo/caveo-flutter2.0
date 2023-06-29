import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/models/servico_model.dart';
import '../../../support/enums/color_bank.dart';
import 'select_color_medical_duty_view_controller.dart';

class SelectColorMedicalDutyViewModel extends SelectColorMedicalDutyProtocol {
  final Servico service;

  @override
  final Localization l10n;

  SelectColorMedicalDutyViewModel({
    required this.service,
    required this.l10n,
  });

  @override
  List<SelectTagColor> get colorBank => SelectTagColor.values;

  @override
  void didTapServiceSummary(String color) {
    service.cor = color;
    onTapServiceSummary?.call(service);
  }
}
