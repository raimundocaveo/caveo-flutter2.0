import 'package:flutter/material.dart';

import '../../api/routes/graphic_routes.dart';
import 'billingChart/billing_chart_view_controller.dart';
import 'billingChart/billing_chart_view_model.dart';
import 'uses_case/billing_chart_use_case.dart';

class BillingChartFactory {
  static StatefulWidget billingChart() {
    final routes = BillingChartRoutes();
    final useCase = BillingChartUseCase(routes: routes);
    final viewModel = BillingChartViewModel(useCase: useCase);

    return BillingChartViewController(viewModel: viewModel);
  }
}
