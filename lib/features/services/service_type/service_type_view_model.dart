// ignore_for_file: public_member_api_docs, sort_constructors_first

import '../../../shared/models/servico_model.dart';
import '../../../shared/models/tipo_model.dart';
import '../components/type_selector/type_selector_item_view.dart';
import '../components/type_selector/type_selector_item_view_model.dart';
import '../use_cases/get_type_service_use_case.dart';
import 'service_type_view_controller.dart';

class ServiceTypeViewModel extends ServiceTypeProtocol implements TypeSelectorItemViewModelDelegate<Tipo> {
  bool _isLoading = false;

  final Servico service;
  final _typeServiceList = List<Tipo>.empty(growable: true);
  final GetTypeServiceUseCaseProtocol getTypeServiceUseCase;

  ServiceTypeViewModel({
    required this.service,
    required this.getTypeServiceUseCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  List<TypeSelectorItemViewModelProtocol> get typeSelectorItems {
    return _typeServiceList.map((type) {
      return TypeSelectorItemViewModel<Tipo>(
        type: type,
        dropdownItemViewModelDelegate: this,
      );
    }).toList();
  }

  @override
  void getTypeService() {
    _setLoading(true);
    getTypeServiceUseCase.execute(
      success: (typeServiceList) {
        _typeServiceList.addAll(typeServiceList);
      },
      failure: (error) {
        onFailure?.call(error.description);
      },
      onComplete: () {
        _setLoading(false);
      },
    );
  }

  @override
  void didTapTypeItem(Tipo type) {
    service.tipo = type;
    onTapTypeService?.call(service);
  }

  void _setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
