import 'package:intl/intl.dart';

import '../../../shared/utils/date_format_utils.dart';
import '../../../support/extensions/double_formatter.dart';
import '../models/monthly_invoice.dart';
import 'invoice_item_view.dart';

class InvoiceItemViewModel extends InvoiceItemViewModelProtocol {
  final MonthlyInvoice monthlyInvoices;

  InvoiceItemViewModel({required this.monthlyInvoices});

  @override
  String get invoiceValue => monthlyInvoices.totalInvoices.toMoney();

  @override
  String get monthAbbr => DateFormatUtils.monthAbbr('$_year-$_month-01') ?? '';

  @override
  String get monthLabel => DateFormatUtils.yMMMM('$_year-$_month-01') ?? '';

  @override
  String get firstDayOfMonthFormatted => _formatDate(firstDayOfMonth);

  @override
  String get lastDayOfMonthFormatted => _formatDate(lastDayOfMonth);

  DateTime get firstDayOfMonth => DateTime.parse('$_year-$_month-01');

  DateTime get lastDayOfMonth => DateTime(firstDayOfMonth.year, firstDayOfMonth.month + 1, 0);

  String _formatDate(DateTime dateTime) {
    return DateFormat('yyyy-MM-dd').format(dateTime).toString();
  }

  String get _month => monthlyInvoices.month.toString().padLeft(2, '0');

  String get _year => monthlyInvoices.year.toString();
}
