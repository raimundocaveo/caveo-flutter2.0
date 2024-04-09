import '../../../support/utils/event_trigger.dart';
import 'scheduling_done_view_controller.dart';

class SchedulingDoneViewModel extends SchedulingDoneProtocol {
  @override
  void didTapFinalize() {
    EventTrigger.triggerEvent(event: Event.finalizou_agendamento_assinatura_digital);
    onTapRegistrationSteps?.call();
  }
}
