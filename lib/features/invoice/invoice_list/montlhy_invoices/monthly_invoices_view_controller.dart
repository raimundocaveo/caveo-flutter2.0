import 'package:flutter/material.dart';

import 'monthly_invoices_view.dart';

class MonthlyInvoicesViewController extends StatefulWidget {
  final MonthlyInvoicesViewModelProtocol viewModel;
  const MonthlyInvoicesViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _MonthlyInvoicesViewController();
}

class _MonthlyInvoicesViewController extends State<MonthlyInvoicesViewController> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.getInvoices();
  }

  @override
  Widget build(BuildContext context) {
    return MonthlyInvoicesView(
      viewModel: widget.viewModel,
    );
  }
}
