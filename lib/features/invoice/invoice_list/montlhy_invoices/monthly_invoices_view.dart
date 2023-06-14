import 'package:flutter/material.dart';

import '../../../../shared/models/fatura_model.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/utils/localize.dart';
import 'components/monthly_invoice_item.dart';

abstract class MonthlyInvoicesViewModelProtocol with ChangeNotifier {
  String get firstDay;
  String get lastDay;
  String get month;
  String get year;
  String getInvoiceIcon(String invoiceStatus);
  List<MonthlyInvoiceItem> get invoiceItems;
  void Function(Fatura invoice)? onTapInvoiceItem;

  void onChangedSearchInvoice(String search);
  void getInvoices();
}

class MonthlyInvoicesView extends StatelessWidget {
  final MonthlyInvoicesViewModelProtocol viewModel;
  final l10n = Localize.instance.l10n;

  MonthlyInvoicesView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: l10n.invoicingTitle,
      subTitle: l10n.invoiceDateSubtitleLabel(viewModel.month, viewModel.year),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: const DefaultTabController(
              length: 5,
              child: Column(
                children: [
                  TabBar(
                    tabs: [],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
