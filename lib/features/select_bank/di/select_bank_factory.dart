import 'package:flutter/material.dart';

import '../../../support/utils/constants.dart';
import '../select_bank_view_controller.dart';
import '../select_bank_view_model.dart';

class SelectBankFactory {
  static const String route = '/select_bank';

  static StatefulWidget selectBank() {
    final viewModel = SelectBankViewModel();

    return SelectBankViewController(
      key: Constants.debugUniqueKey,
      viewModel: viewModel,
    );
  }
}
