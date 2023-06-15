import '../../../../../../shared/models/fatura_model.dart';
import '../../../../../../support/utils/constants.dart';
import '../monthly_invoice_item.dart';
import 'monthly_invoice_list_view.dart';

abstract class MonthlyInvoiceListDelegate {
  void didTapInvoice(Fatura invoice);
}

class MonthlyInvoiceListViewModel extends MonthlyInvoiceListViewModelProtocol {
  List<Fatura> _displayedInvoices = List.empty(growable: true);
  final MonthlyInvoiceListDelegate delegate;
  final List<Fatura> invoices;

  MonthlyInvoiceListViewModel({required this.invoices, required this.delegate}) {
    _displayedInvoices = invoices;
  }

  @override
  List<MonthlyInvoiceItem> get invoiceItems {
    return _displayedInvoices.map((invoice) {
      return MonthlyInvoiceItem(
        icon: _getInvoiceIcon(invoice.status ?? ''),
        title: invoice.enterprise?.name ?? '',
        date: invoice.dataEmissaoFormatada,
        value: invoice.valorServicosFormatado,
        jobLabel: invoice.formattedCountServicos,
        onTap: () => delegate.didTapInvoice(invoice),
      );
    }).toList();
  }

  @override
  void didChangeSearchText(String text) {
    if (text.isEmpty) {
      _displayedInvoices = invoices;
      notifyListeners();
      return;
    }

    _displayedInvoices = invoices.where((invoice) {
      final byClientName = invoice.client?.name?.toLowerCase().contains(text.toLowerCase()) ?? false;
      final byEnterPriseName = invoice.enterprise?.name?.toLowerCase().contains(text.toLowerCase()) ?? false;
      return byClientName || byEnterPriseName;
    }).toList();
    notifyListeners();
  }

  String _getInvoiceIcon(String invoiceStatus) {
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
}
