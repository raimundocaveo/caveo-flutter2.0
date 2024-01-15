import '../../../support/utils/constants.dart';
import 'scheduling_info_view_controller.dart';

class SchedulingInfoViewModel extends SchedulingInfoViewProtocol {
  @override
  String get videoLink => Constants.schedulingVideoLink;

  @override
  void didTapNext() {
    goToSchedulingDate?.call();
  }
}
