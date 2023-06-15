import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../../shared/models/fatura_model.dart';
import '../../../../support/extensions/string_formatter.dart';
import '../../../../support/utils/constants.dart';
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
  List<Fatura> _invoices = [];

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
  String get month => monthRange.firstDay.monthFromDateFormatted().capitalized();

  @override
  String get year => monthRange.firstDay.yearFromDateFormatted();

  @override
  String getInvoiceIcon(String invoiceStatus) {
    switch (invoiceStatus) {
      case Constants.invoiceStatusSuccess:
        return Constants.icSuccessInvoicingPath;
      case Constants.invoiceStatusNotInvoice:
      case Constants.invoiceStatusBillingRequested:
        return Constants.icRequestedPath;
      case Constants.invoiceStatusRequestedCancel:
      case Constants.invoiceStatusCancel:
        return Constants.icCanceledPath;
      case Constants.invoiceStatusErrorInvoice:
      case Constants.invoiceStatusErrorCancel:
      case Constants.invoiceStatusError:
        return Constants.icErrorInvoicingPath;
      default:
        return '';
    }
  }

  @override
  void getInvoices() {
    _isLoading = true;
    getInvoicesUseCase.execute(
      dateRange: monthRange,
      success: (invoices) {
        _invoices = invoices;
      },
      failure: (error) {
        onFailure?.call(error.description);
      },
      onComplete: () => _setLoading(false),
    );
  }

  @override
  MonthlyInvoiceListViewModel getInvoiceListViewModel({String? status}) {
    final invoices = _filterInvoicesByStatus(status);
    return MonthlyInvoiceListViewModel(invoices: invoices, delegate: this);
  }

  List<Fatura> _filterInvoicesByStatus(String? status) {
    if (status == null) return _invoices;

    return _invoices.where((invoice) => invoice.status == status).toList();
  }

  void _setLoading(bool status) {
    _isLoading = status;
    notifyListeners();
  }

  @override
  void didTapInvoice(Fatura invoice) {
    onTapInvoiceItem?.call(invoice);
  }
}
