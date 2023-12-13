import 'package:flutter/widgets.dart';

import '../../../support/utils/constants.dart';
import '../../../support/utils/session_manager.dart';
import '../scheduling_home/scheduling_home_view_controller.dart';
import '../scheduling_home/scheduling_home_view_model.dart';
import '../scheduling_info/scheduling_info_view_controller.dart';
import '../scheduling_info/scheduling_info_view_model.dart';

class SchedulingFactory {
  static const String schedulingHomeRoute = '/scheduling_home';
  static const String schedulingInfoRoute = '/scheduling_info';

  static StatefulWidget schedulingHome() {
    final viewModel = SchedulingHomeViewModel(sessionManager: SessionManager.instance);

    return SchedulingHomeViewController(
      key: Constants.debugUniqueKey,
      viewModel: viewModel,
    );
  }

  static StatefulWidget schedulingInfo() {
    final viewModel = SchedulingInfoViewModel();

    return SchedulingInfoViewController(
      key: Constants.debugUniqueKey,
      viewModel: viewModel,
    );
  }
}
