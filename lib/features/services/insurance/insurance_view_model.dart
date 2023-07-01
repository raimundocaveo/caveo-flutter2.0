import '../../../shared/models/servico_model.dart';
import '../../../shared/models/subtipo_model.dart';
import '../components/type_selector/type_selector_item_view.dart';
import '../components/type_selector/type_selector_item_view_model.dart';
import '../use_cases/get_subtype_service_use_case.dart';
import 'insurance_view_controller.dart';

class InsuranceViewModel extends InsuranceProtocol implements TypeSelectorItemViewModelDelegate<Subtipo> {
  bool _isLoading = false;
  final _insuranceList = List<Subtipo>.empty(growable: true);

  final Servico service;
  final GetSubtypeServiceUseCaseProtocol getSubtypeServiceUseCase;

  InsuranceViewModel({
    required this.service,
    required this.getSubtypeServiceUseCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  List<TypeSelectorItemViewModelProtocol> get typeSelectorItemViewModels {
    return _insuranceList.map((type) {
      return TypeSelectorItemViewModel<Subtipo>(
        type: type,
        dropdownItemViewModelDelegate: this,
      );
    }).toList();
  }

  @override
  void didTapTypeItem(Subtipo type) {
    service.subtipo = type;
    onTapInsurance?.call(service);
  }

  @override
  void loadContent() {
    _getServiceTypeDuty();
  }

  void _getServiceTypeDuty() {
    _setIsLoading(true);
    getSubtypeServiceUseCase.execute(
      type: service.tipo?.id ?? '',
      success: (service) {
        _insuranceList.clear();
        _insuranceList.addAll(service);
      },
      failure: (error) {
        onFailureGetInsurance?.call(error.description);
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
