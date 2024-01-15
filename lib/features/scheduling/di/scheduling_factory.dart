import 'package:flutter/widgets.dart';

import '../../../api/routes/profile_routes.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/session_manager.dart';
import '../scheduling_date/scheduling_date_view_controller.dart';
import '../scheduling_date/scheduling_date_view_model.dart';
import '../scheduling_done/scheduling_done_view_controller.dart';
import '../scheduling_done/scheduling_done_view_model.dart';
import '../scheduling_home/scheduling_home_view_controller.dart';
import '../scheduling_home/scheduling_home_view_model.dart';
import '../scheduling_info/scheduling_info_view_controller.dart';
import '../scheduling_info/scheduling_info_view_model.dart';
import '../use_cases/save_scheduling_use_case.dart';

class SchedulingFactory {
  static const String schedulingHomeRoute = '/scheduling_home';
  static const String schedulingInfoRoute = '/scheduling_info';
  static const String schedulingDateRoute = '/scheduling_date';
  static const String schedulingDoneRoute = '/scheduling_done';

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

  static StatefulWidget schedulingDate() {
    final routes = ProfileRoutes();
    final saveSchedulingUseCase = SaveSchedulingUseCase(routes: routes);
    final viewModel = SchedulingDateViewModel(
      saveSchedulingUseCase: saveSchedulingUseCase,
      l10n: Localize.instance.l10n,
    );

    return SchedulingDateViewController(
      key: Constants.debugUniqueKey,
      viewModel: viewModel,
    );
  }

  static StatefulWidget schedulingDone() {
    final viewModel = SchedulingDoneViewModel();

    return SchedulingDoneViewController(
      key: Constants.debugUniqueKey,
      viewModel: viewModel,
    );
  }
}
