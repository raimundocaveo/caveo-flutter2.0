import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../shared/models/servico_model.dart';
import '../../../shared/models/subtipo_model.dart';
import '../components/type_selector/type_selector_item_view.dart';
import '../components/type_selector/type_selector_item_view_model.dart';
import '../use_cases/get_subtype_service_use_case.dart';
import 'service_medical_duty_type_view_controller.dart';

class ServiceDutyTypeViewModel extends ServiceDutyTypeProtocol implements TypeSelectorItemViewModelDelegate<Subtipo> {
  bool _isLoading = false;
  final _serviceTypeDuty = <Subtipo>[];
  final Servico service;

  final GetSubtypeServiceUseCaseProtocol getServiceTypeDutyUseCase;

  ServiceDutyTypeViewModel({
    required this.service,
    required this.getServiceTypeDutyUseCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  List<TypeSelectorItemViewModelProtocol> get typeSelectorItemViewModels {
    return _serviceTypeDuty.map((type) {
      return TypeSelectorItemViewModel<Subtipo>(
        type: type,
        dropdownItemViewModelDelegate: this,
      );
    }).toList();
  }

  @override
  void loadContent() {
    _getServiceTypeDuty();
  }

  @override
  void didTapTypeItem(Subtipo type) {
    service.subtipo = type;
    onTapTypeDuty?.call(service);
  }

  void _getServiceTypeDuty() {
    _setIsLoading(true);
    getServiceTypeDutyUseCase.execute(
      type: service.tipo?.id ?? '',
      success: (service) {
        _serviceTypeDuty.addAll(service);
      },
      failure: (error) async{
        await Sentry.captureMessage('Erro ao buscar tipos de atendimento: ${error.description}');
        onFailureGetTypeDutyService?.call(error.description);
      },
      onComplete: () {
        _setIsLoading(false);
      },
    );
  }

  void _setIsLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
