import 'package:flutter/material.dart';

import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/extensions/string_formatter.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/localize.dart';
import 'components/monthly_invoice_item.dart';

abstract class MonthlyInvoicesViewModelProtocol with ChangeNotifier {
  String get firstDay;
  String get lastDay;
}

class MonthlyInvoicesView extends StatelessWidget {
  final MonthlyInvoicesViewModelProtocol viewModel;
  final l10n = Localize.instance.l10n;

  MonthlyInvoicesView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: l10n.invoicingTitle,
      subTitle: l10n.invoiceDateSubtitleLabel(
          viewModel.firstDay.monthFromDateFormatted().capitalized(), viewModel.firstDay.yearFromDateFormatted()),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return const Column(
            children: [
              SizedBox(height: 40),
              MonthlyInvoiceItem(
                icon: Constants.icRequestedPath,
                title: 'Hospital Monte Klimklim',
                date: '15 de Julho, 2023',
                value: '8.000,00',
                jobLabel: '3 serviços',
              ),
            ],
          );
        },
      ),
    );
  }
}
