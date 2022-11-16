import 'package:flutter/material.dart';

import '../../api/routes/billing_chart_routes.dart';
import '../../support/utils/localize.dart';
import 'bar_chart/bar_chart_view_controller.dart';
import 'bar_chart/bar_chart_view_model.dart';
import 'billing_chart/billing_chart_view_controller.dart';
import 'billing_chart/billing_chart_view_model.dart';
import 'uses_case/bar_chart_use_case.dart';
import 'uses_case/billing_chart_use_case.dart';

class BillingChartFactory {
  static StatefulWidget billingChart() {
    final routes = BillingChartRoutes();
    final useCase = BillingChartUseCase(routes: routes);
    final viewModel = BillingChartViewModel(useCase: useCase);

    return BillingChartViewController(viewModel: viewModel);
  }

  static StatefulWidget barChart() {
    final routes = BillingChartRoutes();
    final l10n = Localize.instance.l10n;
    final useCase = BarChartUseCase(routes: routes);
    final viewModel = BarChartViewModel(useCase: useCase, l10n: l10n);

    return BarChartViewController(viewModel: viewModel);
  }
}
