import 'package:flutter/material.dart';

import '../../api/routes/report_routes.dart';
import '../../support/utils/localize.dart';
import 'monthtly_report/monthly_report_view_controller.dart';
import 'monthtly_report/monthly_report_view_model.dart';
import 'uses_case/monthly_report_use_case.dart';

class MonthlyReportFactory {
  static const String route = '/monthly_report';

  static StatefulWidget monthlyReport() {
    final routes = ReportRoutes();
    final l10n = Localize.instance.l10n;
    final monthlyReportUseCase = MonthlyReportUseCase(routes: routes);
    final viewModel = MonthlyReportViewModel(
      l10n: l10n,
      monthlyReportUseCase: monthlyReportUseCase,
    );

    return MonthlyReportViewController(viewModel: viewModel);
  }
}
