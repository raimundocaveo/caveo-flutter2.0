import '../../../support/utils/session_manager.dart';
import 'scheduling_home_view_controller.dart';

class SchedulingHomeViewModel extends SchedulingHomeProtocol {
  final SessionManagerProtocol sessionManager;

  SchedulingHomeViewModel({required this.sessionManager});

  @override
  String get username => sessionManager.user?.name ?? '';

  @override
  void didTapNext() {
    goToSchedulingInfo?.call();
  }
}
