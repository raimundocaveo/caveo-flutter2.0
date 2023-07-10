import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import '../../../support/extensions/string_formatter.dart';
import 'service_price_view_controller.dart';

class ServicePriceViewModel extends ServicePriceProtocol {
  final EditableFormArgument<Servico> serviceArguments;
  final Servico _service;
  ServicePriceViewModel({required this.serviceArguments}) : _service = serviceArguments.value;

  @override
  String get clientName => _service.cliente?.name ?? '';

  @override
  String get serviceDate => _service.dataFormatada;

  @override
  String get serviceType => _service.tipo?.description ?? '';

  @override
  void didChangePrice(String newPrice) {
    _service.valorServico = newPrice.moneyToDouble();
  }

  @override
  void didTapNext() {
    if (serviceArguments.isEditable) {
      onTapEditPrice?.call(_service.valorServico ?? 0.0);
      return;
    }

    goToColorSelection?.call(serviceArguments);
  }
}
