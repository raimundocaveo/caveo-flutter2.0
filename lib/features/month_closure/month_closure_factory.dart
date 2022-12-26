import 'package:flutter/material.dart';

import '../../api/routes/taxes_routes.dart';
import '../../support/utils/localize.dart';
import 'month_closure/month_closure_view_controller.dart';
import 'month_closure/month_closure_view_model.dart';
import 'use_cases/get_month_closure_use_case.dart';
import 'use_cases/pay_taxes_use_case.dart';

class MonthClosureFactory {
  static const String route = '/month_closure';

  static StatefulWidget monthClosure(String? id) {
    final routes = TaxesRoutes();
    final l10n = Localize.instance.l10n;
    final payTaxesUseCase = PayTaxesUseCase(routes: routes);
    final getMonthClosureUseCase = GetMonthClosureUseCase(routes: routes);
    final viewModel = MonthClosureViewModel(
      l10n: l10n,
      enterpriseId: id,
      payTaxesUseCase: payTaxesUseCase,
      getMonthClosureUseCase: getMonthClosureUseCase,
    );

    return MonthClosureViewController(viewModel: viewModel);
  }
}
