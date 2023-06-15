import 'package:flutter/material.dart';

import '../../../../shared/screens/forms/fatura/fatura_review.dart';
import 'monthly_invoices_view.dart';

class MonthlyInvoicesViewController extends StatefulWidget {
  final MonthlyInvoicesViewModelProtocol viewModel;
  const MonthlyInvoicesViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _MonthlyInvoicesViewController();
}

class _MonthlyInvoicesViewController extends State<MonthlyInvoicesViewController> with TickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    widget.viewModel.getInvoices();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    _tabController = TabController(
      length: widget.viewModel.tabs.length,
      vsync: this,
    );
    return MonthlyInvoicesView(viewModel: widget.viewModel, tabController: _tabController);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _bind() {
    widget.viewModel.onTapInvoiceItem = (invoice) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) {
          return FaturaReview(
            fatura: invoice,
            enableSubmit: false,
          );
        }),
      );
    };
  }
}
