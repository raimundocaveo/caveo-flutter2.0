import '../../../shared/models/servico_model.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../../support/utils/constants.dart';
import 'patient_view_controller.dart';

class PatientViewModel extends PatientProtocol {
  String _patientName = '';

  final Servico service;

  PatientViewModel({required this.service});

  @override
  String get clientName => service.cliente?.name ?? '';

  @override
  String get serviceDate => service.dataFormatada;

  @override
  String get serviceType => service.tipo?.description ?? '';

  @override
  void didTapNextStep() {
    service.paciente = _patientName;
    final description = service.tipo?.description?.toLowerCase().accentRemoval();
    final healthInsuranceType = Constants.healthInsuranceService.toLowerCase().accentRemoval();

    if (description == healthInsuranceType) {
      goToHealthInsurance?.call(service);
    } else {
      goToServiceObservation?.call(service);
    }
  }

  @override
  void updatePatientName(String? patientName) {
    _patientName = patientName ?? '';
  }
}
