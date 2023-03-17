import 'finished_view_controller.dart';

class FinishedViewModel extends FinishedProtocol {
  @override
  void didTapCompletedForm() {
    onTapCompletedForm?.call();
  }
}
