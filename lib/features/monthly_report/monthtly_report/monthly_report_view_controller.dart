import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../support/components/date_month_picker.dart';
import 'monthly_report_view.dart';

abstract class MonthlyReportProtocol extends MonthlyReportViewModelProtocol {
  void getMonthlyReport();
  void selectDate(DateTime date);
  String Function()? onTapSelectMonth;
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
    widget.viewModel.onTapSelectMonth = () {
      showDialog(
        context: context,
        builder: (_) {
          return BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
            child: Dialog(
              child: DateMonthPicker(
                onTap: (date) {
                  widget.viewModel.selectDate(date);
                  Navigator.pop(context);
                },
              ),
            ),
          );
        },
      );
      return '';
    };
  }
}
