import 'package:flutter/material.dart';

import '../../api/routes/report_routes.dart';
import 'monthtly_report/monthly_report_view_controller.dart';
import 'monthtly_report/monthly_report_view_model.dart';
import 'uses_case/monthly_report_use_case.dart';

class MonthlyReportFactory {
  static StatefulWidget monthlyReport() {
    final routes = ReportRoutes();
    final monthlyReportUseCase = MonthlyReportUseCase(routes: routes);
    final viewModel = MonthlyReportViewModel(monthlyReportUseCase: monthlyReportUseCase);

    return MonthlyReportViewController(key: ValueKey(viewModel), viewModel: viewModel);
  }
}
