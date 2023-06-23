import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/models/servico_model.dart';
import '../models/medical_duty.dart';
import '../use_cases/get_service_type_duty_use_case.dart';
import 'service_medical_duty_type_view_controller.dart';

class ServiceDutyTypeViewModel extends ServiceDutyTypeProtocol {
  bool _isLoading = true;
  final List<MedicalDuty> _serviceTypeDuty = [];
  final Servico service;

  @override
  final Localization l10n;
  final GetServiceTypeDutyUseCaseProtocol getServiceTypeDutyUseCase;

  ServiceDutyTypeViewModel({
    required this.l10n,
    required this.service,
    required this.getServiceTypeDutyUseCase,
  });

  @override
  void loadContent() {
    _getServiceTypeDuty();
  }

  @override
  void didTapService() {
    onTapServiceDuty?.call(service);
  }

  void _getServiceTypeDuty() {
    _setIsLoading(true);
    getServiceTypeDutyUseCase.execute(type: 3);
  }

  void _setIsLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
