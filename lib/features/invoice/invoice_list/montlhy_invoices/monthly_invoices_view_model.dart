import '../../../../support/extensions/string_formatter.dart';
import '../../models/monthly_invoice_range.dart';
import 'monthly_invoices_view.dart';

class MonthlyInvoicesViewModel extends MonthlyInvoicesViewModelProtocol {
  final MonthlyInvoiceRange monthRange;

  MonthlyInvoicesViewModel({required this.monthRange});

  @override
  String get firstDay => monthRange.firstDay;

  @override
  String get lastDay => monthRange.lastDay;

  @override
  String get month => monthRange.firstDay.monthFromDateFormatted().capitalized();

  @override
  String get year => monthRange.firstDay.yearFromDateFormatted();

  @override
  void onChangedSearchInvoice(String search) {}
}
