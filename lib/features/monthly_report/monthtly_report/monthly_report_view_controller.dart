import 'package:flutter/material.dart';

import '../../../support/components/month_view_item_widget.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
import 'monthly_report_view.dart';

abstract class MonthlyReportProtocol extends MonthlyReportViewModelProtocol {
  String get previousMonth;
  void getMonthlyReport();
  void selectDate(DateTime date);
  String? Function()? onTapSelectMonth;
  void Function(String error)? onFailureGetReport;
}

class MonthlyReportViewController extends StatefulWidget {
  final MonthlyReportProtocol viewModel;
  static const String route = '/monthly_report';

  const MonthlyReportViewController({super.key, required this.viewModel});

  @override
  State<MonthlyReportViewController> createState() => _MonthlyReportViewControllerState();
}

class _MonthlyReportViewControllerState extends State<MonthlyReportViewController> {
  @override
  void initState() {
    widget.viewModel.getMonthlyReport();
    _bind();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MonthlyReportView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onFailureGetReport = (error) {
      final l10n = Localize.instance.l10n;

      showDefaultDialog(
        content: error,
        headTitle: l10n.tryAgainLater,
      );
    };

    widget.viewModel.onTapSelectMonth = () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return MonthViewItemWidget(
              year: widget.viewModel.year,
              month: widget.viewModel.previousMonth,
              onTap: (date) {
                widget.viewModel.selectDate(date);
                Navigator.pop(context);
              },
            );
          },
        ),
      );
    };
  }
}
