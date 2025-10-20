import 'package:flutter/material.dart';

import '../../../../shared/screens/forms/fatura/faturar_form.dart';
import '../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../support/utils/constants.dart';
import '../../invoice_factory.dart';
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
    _bind();
    widget.viewModel.getInvoices();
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
    widget.viewModel.onTapNewInvoice = () {
      Navigator.push(context, MaterialPageRoute(builder: (context) => const FaturarForm()));
    };

    widget.viewModel.onTapInvoiceItem = (invoice) {
      Navigator.pushNamed(context, InvoiceFactory.invoiceDetailsRoute, arguments: invoice)
          .whenComplete(() => widget.viewModel.getInvoices());
    };

    widget.viewModel.onFailure = (l10n, error) {
      if (mounted) {
        showDefaultBottomSheet(
          context: context,
          title: 'l10n?.alertTryAgainLaterTitle',
          iconPath: Constants.icRedClosePath,
          message: error,
          cancelButtonLabel: 'l10n.closeLabel',
          onTapCancelButton: Navigator.of(context).pop,
        );
      }
    };
  }
}
