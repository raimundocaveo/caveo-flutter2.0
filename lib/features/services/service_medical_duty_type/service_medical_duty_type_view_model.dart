import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/models/servico_model.dart';
import 'service_medical_duty_type_view_controller.dart';

class ServiceDutyTypeViewModel extends ServiceDutyTypeProtocol {
  final Servico service;

  @override
  final Localization l10n;

  ServiceDutyTypeViewModel({required this.l10n, required this.service});

  @override
  void didTapService12Hours() {
    onTapServiceDuty12Hours?.call();
  }

  @override
  void didTapService24Hours() {
    onTapServiceDuty24Hours?.call(service);
  }

  @override
  void didTapService6Hours() {
    onTapServiceDuty6Hours?.call();
  }
}
