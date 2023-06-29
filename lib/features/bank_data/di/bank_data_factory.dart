import 'package:flutter/material.dart';

import '../../../api/routes/bank_data_routes.dart';
import '../../../support/utils/localize.dart';
import '../bank_data_view_controller.dart';
import '../bank_data_view_model.dart';
import '../use_cases/get_bank_data_use_case.dart';
import '../use_cases/save_bank_data_use_case.dart';
import '../use_cases/update_bank_data_use_case.dart';

class BankDataFactory {
  static const String route = '/bank_data';

  static StatefulWidget bankData() {
    final routes = BankDataRoutes();
    final l10n = Localize.instance.l10n;
    final getBankDataUsecase = GetBankDataUseCase(routes: routes);
    final saveBankDataUsecase = SaveBankDataUseCase(routes: routes);
    final updateBankDataUsecase = UpdateBankDataUseCase(routes: routes);
    final viewModel = BankDataViewModel(
      l10n: l10n,
      getBankDataUsecase: getBankDataUsecase,
      saveBankDataUsecase: saveBankDataUsecase,
      updateBankDataUsecase: updateBankDataUsecase,
    );
    return BankDataViewController(
      viewModel: viewModel,
    );
  }
}
