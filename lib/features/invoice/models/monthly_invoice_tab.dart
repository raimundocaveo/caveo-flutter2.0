
import '../../../localization/localization.dart';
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
      MonthlyInvoiceTab(name: l10n.invoiceTabCanceledTitle, status: InvoiceStatus.canceled),
    ];
  }
}
