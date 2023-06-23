import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/models/servico_model.dart';
import '../../../shared/models/subtipo_model.dart';
import '../components/type_selector/type_selector_item_view.dart';
import '../components/type_selector/type_selector_item_view_model.dart';
import '../use_cases/get_service_type_duty_use_case.dart';
import 'service_medical_duty_type_view_controller.dart';

class ServiceDutyTypeViewModel extends ServiceDutyTypeProtocol implements TypeSelectorItemViewModelDelegate<Subtipo> {
  bool _isLoading = false;
  final List<Subtipo> _serviceTypeDuty = [];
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
      failure: (error) {},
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
