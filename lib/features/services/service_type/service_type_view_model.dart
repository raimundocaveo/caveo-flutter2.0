import '../../../shared/models/servico_model.dart';
import '../../../shared/models/tipo_model.dart';
import 'service_type_view_controller.dart';

class ServiceTypeViewModel extends ServiceTypeProtocol {
  Tipo type;

  ServiceTypeViewModel({required this.type});

  @override
  void didTapDuty() {
    final service = Servico();
    service.tipoId = type.id;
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
