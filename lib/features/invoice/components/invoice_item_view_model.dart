import '../../../shared/utils/datetime_util.dart';
import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../models/monthly_invoice.dart';
import '../models/monthly_invoice_range.dart';
import 'invoice_item_view.dart';

class InvoiceItemViewModel extends InvoiceItemViewModelProtocol {
  final MonthlyInvoice monthlyInvoices;
  final Function(MonthlyInvoiceRange dateRange) onTapInvoiceItem;

  InvoiceItemViewModel({
    required this.monthlyInvoices,
    required this.onTapInvoiceItem,
  });

  DateTime get _date => DateTime(monthlyInvoices.year, monthlyInvoices.month);

  @override
  String get invoiceValue => monthlyInvoices.totalInvoices.toMoney();

  @override
  String get monthAbbr => _date.toFormattedString(DateFormatType.monthDisplay).capitalized();

  @override
  String get monthAndYearLabel => _date.toFormattedString(DateFormatType.fullMonthAndYearDisplay).capitalized();

  @override
  void didTapInvoiceItem() {
    final invoiceRange = MonthlyInvoiceRange(
      firstDay: _date.firstDayOfMonth().toFormattedString(DateFormatType.request),
      lastDay: _date.lastDayOfMonth().toFormattedString(DateFormatType.request),
    );
    onTapInvoiceItem(invoiceRange);
  }
}
