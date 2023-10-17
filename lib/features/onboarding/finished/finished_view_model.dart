import '../../../support/utils/event_trigger.dart';
import 'finished_view_controller.dart';

class FinishedViewModel extends FinishedProtocol {
  final String message;

  FinishedViewModel({required this.message});

  @override
  void didTapCompletedForm() {
    EventTrigger.triggerEvent(event: Event.finalizou_coleta_documentos);

    onTapCompletedForm?.call();
  }

  @override
  String get finishedMessage => message;
}
