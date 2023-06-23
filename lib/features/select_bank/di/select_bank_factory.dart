import 'package:flutter/material.dart';

import '../../../api/routes/bank_data_routes.dart';
import '../../../support/utils/constants.dart';
import '../select_bank_view_controller.dart';
import '../select_bank_view_model.dart';
import '../use_cases/get_banks_use_case.dart';

class SelectBankFactory {
  static const String route = '/select_bank';

  static StatefulWidget selectBank() {
    final routes = BankDataRoutes();
    final getBanksUseCase = GetBanksUseCase(routes: routes);
    final viewModel = SelectBankViewModel(getBanksUseCase: getBanksUseCase);

    return SelectBankViewController(
      key: Constants.debugUniqueKey,
      viewModel: viewModel,
    );
  }
}
