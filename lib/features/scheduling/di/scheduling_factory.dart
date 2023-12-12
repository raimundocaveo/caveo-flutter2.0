import 'package:flutter/widgets.dart';

import '../../../support/utils/constants.dart';
import '../../../support/utils/session_manager.dart';
import '../scheduling_home/scheduling_home_view_controller.dart';
import '../scheduling_home/scheduling_home_view_model.dart';

class SchedulingFactory {
  static const String route = '/scheduling_home';

  static StatefulWidget schedulingHome() {
    final viewModel = SchedulingHomeViewModel(sessionManager: SessionManager.instance);

    return SchedulingHomeViewController(
      key: Constants.debugUniqueKey,
      viewModel: viewModel,
    );
  }
}
