import '../../../shared/models/servico_model.dart';
import '../../../support/utils/constants.dart';
import 'service_observation_view_controller.dart';

class ServiceObservationViewModel extends ServiceObservationProtocol {
  final Servico service;
  ServiceObservationViewModel({required this.service});

  @override
  String get clientName => service.cliente?.name ?? '';

  @override
  String get serviceDate => service.dataFormatada;

  @override
  String get serviceType => service.tipo?.description ?? '';

  @override
  void didChangeObservation(String text) {
    service.observacoes = text;
  }

  @override
  void didTapNext() {
    if (service.tipo?.description == Constants.dutyService) {
      goToServiceValue?.call(service);
    } else {
      goToServiceDetails?.call(service);
    }
  }
}
