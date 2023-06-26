import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../../models/invoice.dart';
import '../../../../support/enums/invoice_status.dart';
import '../../../../support/extensions/string_formatter.dart';
import '../../models/monthly_invoice_range.dart';
import '../../models/monthly_invoice_tab.dart';
import '../../use_cases/get_invoices_use_case.dart';
import 'components/monthly_invoice_list/monthly_invoice_list_view_model.dart';
import 'monthly_invoices_view.dart';

class MonthlyInvoicesViewModel extends MonthlyInvoicesViewModelProtocol implements MonthlyInvoiceListDelegate {
  final Localization l10n;
  final MonthlyInvoiceRange monthRange;
  final GetInvoicesUseCaseProtocol getInvoicesUseCase;

  bool _isLoading = true;
  List<Invoice> _invoices = [];

  MonthlyInvoicesViewModel({
    required this.l10n,
    required this.monthRange,
    required this.getInvoicesUseCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  List<MonthlyInvoiceTab> get tabs => MonthlyInvoiceTab.allTabs(l10n);

  @override
  String get subtitle {
    final date = monthRange.firstDay;
    return l10n.invoiceDateSubtitleLabel(
      date.monthFromDateFormatted().capitalized(),
      date.yearFromDateFormatted(),
    );
  }

  @override
  void getInvoices() {
    _setLoading(true);
    getInvoicesUseCase.execute(
      dateRange: monthRange,
      success: (invoices) {
        _invoices = invoices;
      },
      failure: (error) {
        onFailure?.call(l10n, error.description);
      },
      onComplete: () => _setLoading(false),
    );
  }

  @override
  void didTapInvoice(Invoice invoice) {
    onTapInvoiceItem?.call(invoice);
  }

  @override
  MonthlyInvoiceListViewModel getInvoiceListViewModel({InvoiceStatus? status}) {
    final invoices = _filterInvoicesByStatus(status);
    return MonthlyInvoiceListViewModel(invoices: invoices, delegate: this);
  }

  List<Invoice> _filterInvoicesByStatus(InvoiceStatus? status) {
    if (status == null) return _invoices;

    return _invoices.where((invoice) => invoice.status == status).toList();
  }

  void _setLoading(bool status) {
    _isLoading = status;
    notifyListeners();
  }
}
