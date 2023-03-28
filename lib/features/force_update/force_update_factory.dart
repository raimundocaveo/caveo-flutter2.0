import 'package:flutter/material.dart';

import 'force_update/force_update_view_controller.dart';
import 'force_update/force_update_view_model.dart';

class ForceUpdateFactory {
  static const String route = '/force_update';

  static StatefulWidget forceUpdate() {
    final viewModel = ForceUpdateViewModel();

    return ForceUpdateViewController(viewModel: viewModel);
  }
}
