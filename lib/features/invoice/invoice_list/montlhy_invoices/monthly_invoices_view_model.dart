import '../../../../shared/models/fatura_model.dart';
import '../../../../support/extensions/string_formatter.dart';
import '../../../../support/utils/constants.dart';
import '../../models/monthly_invoice_range.dart';
import '../../use_cases/get_invoices_use_case.dart';
import 'components/monthly_invoice_item.dart';
import 'monthly_invoices_view.dart';

class MonthlyInvoicesViewModel extends MonthlyInvoicesViewModelProtocol {
  final MonthlyInvoiceRange monthRange;
  List<Fatura> _invoices = [];

  final GetInvoicesUseCaseProtocol getInvoicesUseCase;

  MonthlyInvoicesViewModel({
    required this.monthRange,
    required this.getInvoicesUseCase,
  });
//Todo: Lista de filtragem das faturas
  // List<String> get {
  //   return [
  //     'Todos',
  //     'Solicitadas',
  //     'Faturadas',
  //     'Canceladas',
  //     'Erro no faturamento',
  //   ];
  // }

  @override
  String get firstDay => monthRange.firstDay;

  @override
  String get lastDay => monthRange.lastDay;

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
    getInvoicesUseCase.execute(
      dateRange: monthRange,
      success: (invoices) {
        _invoices = invoices;
        notifyListeners();
      },
      failure: (error) {},
    );
  }

  @override
  void onChangedSearchInvoice(String search) {}
}
