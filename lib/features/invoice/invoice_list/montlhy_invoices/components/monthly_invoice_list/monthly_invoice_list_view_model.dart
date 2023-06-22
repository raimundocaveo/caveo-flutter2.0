import '../../../../../../models/invoice.dart';
import '../../../../../../shared/utils/currency_format.dart';
import '../../../../../../shared/utils/date_format_utils.dart';
import '../monthly_invoice_item.dart';
import 'monthly_invoice_list_view.dart';

abstract class MonthlyInvoiceListDelegate {
  void didTapInvoice(Invoice invoice);
}

class MonthlyInvoiceListViewModel extends MonthlyInvoiceListViewModelProtocol {
  List<Invoice> _displayedInvoices = List.empty(growable: true);
  final MonthlyInvoiceListDelegate delegate;
  final List<Invoice> invoices;

  MonthlyInvoiceListViewModel({
    required this.invoices,
    required this.delegate,
  }) {
    _displayedInvoices = invoices;
  }

  @override
  List<MonthlyInvoiceItem> get invoiceItems {
    return _displayedInvoices.map((invoice) {
      return MonthlyInvoiceItem(
        icon: invoice.status?.style.listingIconPath ?? '',
        title: invoice.client?.name ?? '',
        date: DateFormatUtils.yMMMMd(invoice.issueDate) ?? '',
        value: CurrencyFormat.money(invoice.amount) ?? '',
        serviceCount: invoice.services?.length ?? 0,
        onTap: () => delegate.didTapInvoice(invoice),
      );
    }).toList();
  }

  @override
  void didChangeSearchText(String text) {
    if (text.isEmpty) {
      _resetList();
      return;
    }

    _filterList(text);
    notifyListeners();
  }

  void _resetList() {
    _displayedInvoices = invoices;
    notifyListeners();
  }

  void _filterList(String text) {
    _displayedInvoices = invoices.where((invoice) {
      final byClientName = invoice.client?.name.toLowerCase().contains(text.toLowerCase()) ?? false;
      return byClientName;
    }).toList();
  }
}
