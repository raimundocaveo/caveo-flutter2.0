import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import '../../../support/utils/constants.dart';
import 'service_observation_view_controller.dart';

class ServiceObservationViewModel extends ServiceObservationProtocol {
  final EditableFormArgument<Servico> serviceArguments;
  late final Servico _service;
  ServiceObservationViewModel({required this.serviceArguments}) {
    _service = serviceArguments.value;
  }

  @override
  String get clientName => _service.cliente?.name ?? '';

  @override
  String get serviceDate => _service.dataFormatada;

  @override
  String get serviceType => _service.tipo?.description ?? '';

  @override
  void didChangeObservation(String text) {
    _service.observacoes = text;
  }

  @override
  void didTapNext() {
    if (serviceArguments.isEditable) {
      onTapEditObservation?.call(_service.observacoes ?? '');
    }

    if (_service.tipo?.description == Constants.dutyService) {
      goToServicePrice?.call(serviceArguments);
    } else {
      goToServiceDetails?.call(serviceArguments);
    }
  }
}
