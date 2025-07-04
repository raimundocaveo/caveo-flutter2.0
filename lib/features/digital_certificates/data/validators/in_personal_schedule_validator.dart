import 'package:lucid_validation/lucid_validation.dart';

import '../../personal/domain/models/digital_certificate_personal_model.dart';

class InPersonalScheduleValidator extends LucidValidator<DigitalCertificatePersonalModel> {
  InPersonalScheduleValidator() {
    ruleFor((model) => model.date, key: 'date').must(
      (date) => date != null,
      'Data do agendamento inválida',
      'date',
    );
    
    ruleFor((model) => model.time, key: 'time').must(
      (time) => time != null,
      'Hora do agendamento inválida',
      'time',
    );

    ruleFor((model) => model.place?.id, key: 'placeId').isNotNull(
      message: 'O local de agendamento é obrigatório.',
    );
  } 
}
