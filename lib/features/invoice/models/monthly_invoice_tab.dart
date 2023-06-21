import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/utils/constants.dart';

class MonthlyInvoiceTab {
  final String name;
  final String? status;

  MonthlyInvoiceTab({required this.name, this.status});

  static List<MonthlyInvoiceTab> allTabs(Localization l10n) {
    return [
      MonthlyInvoiceTab(name: l10n.invoiceTabAllTitle),
      MonthlyInvoiceTab(name: l10n.invoiceTabRequestedTitle, status: Constants.invoiceStatusBillingRequested),
      MonthlyInvoiceTab(name: l10n.invoiceTabSuccessTitle, status: Constants.invoiceStatusSuccess),
      MonthlyInvoiceTab(name: l10n.invoiceTabErrorTitle, status: Constants.invoiceStatusErrorInvoice),
      MonthlyInvoiceTab(name: l10n.invoiceTabCanceledTitle, status: Constants.invoiceStatusCancel),
    ];
  }
}
