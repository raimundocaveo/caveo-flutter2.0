import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../shared/models/servico_model.dart';
import '../../../shared/models/tipo_model.dart';
import '../components/type_selector/type_selector_item_view.dart';
import '../components/type_selector/type_selector_item_view_model.dart';
import '../use_cases/get_type_service_use_case.dart';
import 'service_type_view_controller.dart';

class ServiceTypeViewModel extends ServiceTypeProtocol implements TypeSelectorItemViewModelDelegate<Tipo> {
  bool _isLoading = false;
  final _typeServiceList = List<Tipo>.empty(growable: true);

  final GetTypeServiceUseCaseProtocol getTypeServiceUseCase;

  ServiceTypeViewModel({
    required this.getTypeServiceUseCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  List<TypeSelectorItemViewModelProtocol> get typeSelectorItemViewModels {
    return _typeServiceList.map((type) {
      return TypeSelectorItemViewModel<Tipo>(
        type: type,
        dropdownItemViewModelDelegate: this,
      );
    }).toList();
  }

  @override
  void loadContent() {
    _setLoading(true);
    getTypeServiceUseCase.execute(
      success: (typeServiceList) {
        _typeServiceList.addAll(typeServiceList);
      },
      failure: (error) async  {
        await Sentry.captureMessage('Erro ao obter lista de tipos de serviço: ${error.description}');
        onFailureGetTypeService?.call(error.description);
      },
      onComplete: () {
        _setLoading(false);
      },
    );
  }

  @override
  void didTapTypeItem(Tipo type) {
    final service = Servico(tipo: type);
    onTapTypeService?.call(service);
  }

  void _setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
