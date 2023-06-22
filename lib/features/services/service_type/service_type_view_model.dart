import '../../../shared/models/servico_model.dart';
import 'service_type_view_controller.dart';

class ServiceTypeViewModel extends ServiceTypeProtocol {
  @override
  void didTapDuty() {
    final service = Servico();
    service.tipoId = '3';
    onTapDuty?.call(service);
  }

  @override
  void didTapHealthInsurance() {
    // TODO: implement didTapHealthInsurance
  }

  @override
  void didTapOthers() {
    // TODO: implement didTapOthers
  }

  @override
  void didTapParticular() {
    // TODO: implement didTapParticular
  }
}
