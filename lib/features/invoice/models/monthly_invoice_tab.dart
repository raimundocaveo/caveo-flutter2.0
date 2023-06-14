import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/utils/constants.dart';

class MonthlyInvoiceTab {
  final String name;
  final String? status;

  MonthlyInvoiceTab({required this.name, this.status});

  static List<MonthlyInvoiceTab> allTabs(Localization l10n) {
    return [
      MonthlyInvoiceTab(name: 'Todos'),
      MonthlyInvoiceTab(name: 'Solicitado', status: Constants.invoiceStatusBillingRequested),
      MonthlyInvoiceTab(name: 'Faturado', status: Constants.invoiceStatusSuccess),
      MonthlyInvoiceTab(name: 'Erro no faturamento', status: Constants.invoiceStatusErrorInvoice),
      MonthlyInvoiceTab(name: 'Cancelado', status: Constants.invoiceStatusCancel),
    ];
  }
}
