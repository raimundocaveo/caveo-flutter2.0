import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../api/routes/report_routes.dart';
import '../../support/utils/localize.dart';
import 'monthtly_report/monthly_report_view_controller.dart';
import 'monthtly_report/monthly_report_view_model.dart';
import 'select_report_year/select_report_year_view_controller.dart';
import 'select_report_year/select_report_year_view_model.dart';
import 'uses_case/monthly_report_use_case.dart';

class MonthlyReportFactory {
  static const String monthlyReportRoute = '/monthly_report';
  static const String selectReportRoute = '/select_report';

  static StatefulWidget monthlyReport() {
    final routes = ReportRoutes();
    final l10n = Localize.instance.l10n;
    final monthlyReportUseCase = MonthlyReportUseCase(routes: routes);
    final viewModel = MonthlyReportViewModel(
      l10n: l10n,
      monthlyReportUseCase: monthlyReportUseCase,
    );

    final key = kDebugMode ? UniqueKey() : null;

    return MonthlyReportViewController(key: key, viewModel: viewModel);
  }

  static StatefulWidget selectReportYear() {
    final viewModel = SelectReportYearViewModel();

    final key = kDebugMode ? UniqueKey() : null;

    return SelectReportYearViewController(key: key, viewModel: viewModel);
  }
}
