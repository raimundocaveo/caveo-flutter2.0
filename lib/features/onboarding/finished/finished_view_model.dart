import 'finished_view_controller.dart';

class FinishedViewModel extends FinishedProtocol {
  final String message;

  FinishedViewModel({required this.message});

  @override
  void didTapCompletedForm() {
    onTapCompletedForm?.call();
  }

  @override
  String get finishedMessage => message;
}
