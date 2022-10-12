import 'package:flutter/material.dart';

import '../../api/routes/billing_chart_routes.dart';
import 'billing_chart/billing_chart_view_controller.dart';
import 'billing_chart/billing_chart_view_model.dart';
import 'uses_case/billing_chart_use_case.dart';

class BillingChartFactory {
  static StatefulWidget billingChart() {
    final routes = BillingChartRoutes();
    final useCase = BillingChartUseCase(routes: routes);
    final viewModel = BillingChartViewModel(useCase: useCase);

    return BillingChartViewController(viewModel: viewModel);
  }
}
