import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../../shared/models/fatura_model.dart';
import '../../../../support/extensions/string_formatter.dart';
import '../../../../support/utils/constants.dart';
import '../../models/monthly_invoice_range.dart';
import '../../models/monthly_invoice_tab.dart';
import '../../use_cases/get_invoices_use_case.dart';
import 'components/monthly_invoice_item.dart';
import 'monthly_invoices_view.dart';

class MonthlyInvoicesViewModel extends MonthlyInvoicesViewModelProtocol {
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
  List<MonthlyInvoiceItem> get invoiceItems {
    final items = _invoices.map((invoice) {
      return MonthlyInvoiceItem(
        icon: getInvoiceIcon(invoice.status ?? ''),
        title: invoice.enterprise?.name ?? '',
        date: invoice.dataEmissaoFormatada,
        value: invoice.valorServicosFormatado,
        jobLabel: invoice.formattedCountServicos,
        onTap: () => onTapInvoiceItem?.call(invoice),
      );
    });
    return items.toList();
  }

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

  // TODO remover ou implementar
  @override
  void onChangedSearchInvoice(String search) {}

  @override
  List<MonthlyInvoiceItem> getInvoiceItemsByStatus(String? status) {
    final invoices = _filterInvoicesByStatus(status);

    return invoices
        .map((invoice) => MonthlyInvoiceItem(
              icon: getInvoiceIcon(invoice.status ?? ''),
              title: invoice.enterprise?.name ?? '',
              date: invoice.dataEmissaoFormatada,
              value: invoice.valorServicosFormatado,
              jobLabel: invoice.formattedCountServicos,
              onTap: () => onTapInvoiceItem?.call(invoice),
            ))
        .toList();
  }

  List<Fatura> _filterInvoicesByStatus(String? status) {
    if (status == null) return _invoices;

    return _invoices.where((invoice) => invoice.status == status).toList();
  }

  void _setLoading(bool status) {
    _isLoading = status;
    notifyListeners();
  }
}
