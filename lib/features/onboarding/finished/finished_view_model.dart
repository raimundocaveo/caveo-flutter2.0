import '../../../shared/models/myself_model.dart';
import '../../../support/utils/event_trigger.dart';
import '../models/finished_form_arguments.dart';
import 'finished_view_controller.dart';

class FinishedViewModel extends FinishedProtocol {
  final FinishedFormArguments arguments;

  FinishedViewModel({required this.arguments});

  @override
  String get finishedMessage => arguments.message;

  bool get isCompanyExchange => arguments.profile.businessProfile == BusinessProfile.accountingExchange;

  @override
  void didTapCompletedForm() {
    EventTrigger.triggerEvent(event: Event.finalizou_coleta_documentos);

    if (isCompanyExchange) {
      onTapCompletedForm?.call();
      return;
    }

    goToSchedulingCertificate?.call();
  }
}
