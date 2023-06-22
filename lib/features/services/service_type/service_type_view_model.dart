import 'service_type_view_controller.dart';

class ServiceTypeViewModel extends ServiceTypeProtocol {
  @override
  void didTapDuty() {
    onTapduty?.call();
  }

  @override
  void didTapHealthInsurance() {
    onTapHealthInsurance?.call();
  }

  @override
  void didTapOthers() {
    onTapOthers?.call();
  }

  @override
  void didTapParticular() {
    onTapParticular?.call();
  }
}
