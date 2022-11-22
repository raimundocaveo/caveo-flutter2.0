import 'package:flutter/material.dart';

import 'monthtly_report/monthly_report_view_controller.dart';
import 'monthtly_report/monthly_report_view_model.dart';

class MonthlyReportFactory {
  static StatefulWidget monthlyReport() {
    final viewModel = MonthlyReportViewModel();

    return MonthlyReportViewController(viewModel: viewModel);
  }
}
