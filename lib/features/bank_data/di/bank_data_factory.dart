import 'package:flutter/material.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../support/utils/localize.dart';
import '../../banking/use_cases/get_bank_account_use_case.dart';
import '../../banking/use_cases/get_transactions_limits_use_case.dart';
import '../bank_data_view_controller.dart';
import '../bank_data_view_model.dart';

class BankDataFactory {
  static const String route = '/bank_data';

  static StatefulWidget bankData() {
    final l10n = Localize.instance.l10n;
    final bankingRoutes = BankingRoutes();

    final getBankDetailsUseCase = GetBankAccountUseCase(routes: bankingRoutes);
    final getTransactionsLimitsUseCase = GetTransactionsLimitsUseCase(routes: bankingRoutes);
    
    final viewModel = BankDataViewModel(
      l10n: l10n,
      getBankDetailsUseCase: getBankDetailsUseCase,
      getTransactionsLimitsUseCase: getTransactionsLimitsUseCase,
    );

    return BankDataViewController(
      viewModel: viewModel,
    );
  }
}
