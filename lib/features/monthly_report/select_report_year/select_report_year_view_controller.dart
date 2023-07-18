import 'package:flutter/material.dart';

import 'select_report_year_view.dart';

abstract class SelectReportYearProtocol extends SelectReportYearViewModelProtocol {
  void Function(DateTime date)? onTapMonth;
}

class SelectReportYearViewController<ViewModel extends SelectReportYearProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const SelectReportYearViewController({super.key, required this.viewModel});

  @override
  State<SelectReportYearViewController> createState() => _SelectReportYearViewControllerState();
}

class _SelectReportYearViewControllerState extends State<SelectReportYearViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return SelectReportYearView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapMonth = (date) {
      Navigator.pop<DateTime>(context, date);
    };
  }
}
