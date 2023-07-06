import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import '../../../support/enums/select_tag_color.dart';
import 'select_color_medical_duty_view_controller.dart';

class SelectColorMedicalDutyViewModel extends SelectColorMedicalDutyProtocol {
  final EditableFormArgument<Servico> service;

  @override
  final Localization l10n;

  SelectColorMedicalDutyViewModel({
    required this.service,
    required this.l10n,
  });

  @override
  List<SelectTagColor> get tagColors => SelectTagColor.values;

  @override
  void didTapColor(String color) {
    service.value.cor = color;
    onTapServiceSummary?.call(service);
  }
}
