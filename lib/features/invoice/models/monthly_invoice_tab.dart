import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/enums/invoice_status.dart';

class MonthlyInvoiceTab {
  final String name;
  final InvoiceStatus? status;

  MonthlyInvoiceTab({required this.name, this.status});

  static List<MonthlyInvoiceTab> allTabs(Localization l10n) {
    return [
      MonthlyInvoiceTab(name: l10n.invoiceTabAllTitle),
      MonthlyInvoiceTab(name: l10n.requestedLabel, status: InvoiceStatus.billingRequested),
      MonthlyInvoiceTab(name: l10n.processingLabel, status: InvoiceStatus.processingBilling),
      MonthlyInvoiceTab(name: l10n.issuedInvoicesLabel, status: InvoiceStatus.billed),
      //TODO:Comentamos essa tab pois não tratamos essa situação, mas caso solicitem iremos reativar
      // MonthlyInvoiceTab(name: l10n.invoiceTabErrorTitle, status: InvoiceStatus.error),
      MonthlyInvoiceTab(name: l10n.invoiceTabCanceledTitle, status: InvoiceStatus.canceled),
    ];
  }
}
