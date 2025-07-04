import 'package:lucid_validation/lucid_validation.dart';

import '../../personal/domain/models/digital_certificate_personal_model.dart';

class OnlineScheduleValidator extends LucidValidator<DigitalCertificatePersonalModel> {
  OnlineScheduleValidator() {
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
  } 
}
