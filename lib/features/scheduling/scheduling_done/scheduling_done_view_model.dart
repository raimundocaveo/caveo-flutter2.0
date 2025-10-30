import '../../../support/utils/event_trigger.dart';
import 'scheduling_done_view_controller.dart';

class SchedulingDoneViewModel extends SchedulingDoneProtocol {
  @override
  void didTapFinalize() {
    EventTrigger.triggerEvent(event: Event.finalizouAgendamentoAssinaturaDigital);
    onTapRegistrationSteps?.call();
  }
}
