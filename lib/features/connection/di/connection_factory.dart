import 'package:flutter/widgets.dart';

import '../../../support/utils/constants.dart';
import '../connection_state/connection_state_view_controller.dart';
import '../connection_state/connection_state_view_model.dart';

class ConnectionFactory {
  static const route = '/connection_state';

  static StatefulWidget connectionState() {
    final viewModel = ConnectionStateViewModel();

    return ConnectionStateViewController(
      viewModel: viewModel,
      key: Constants.debugUniqueKey,
    );
  }
}
