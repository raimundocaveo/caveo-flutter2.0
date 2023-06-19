import '../../../../shared/utils/datetime_util.dart';
import '../../../../support/extensions/date_time_formatter.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/extensions/string_formatter.dart';
import '../../../invoice/models/monthly_invoice.dart';
import 'service_type_item_view.dart';

class ServiceTypeItemViewModel extends ServiceTypeItemViewModelProtocol {
  final MonthlyInvoice monthlyServiceType;

  ServiceTypeItemViewModel({required this.monthlyServiceType});

  DateTime get _date => DateTime(monthlyServiceType.year, monthlyServiceType.month);

  @override
  String get invoiceValue => monthlyServiceType.totalInvoices.toMoney();

  @override
  String get monthAbbr => _date.toFormattedString(DateFormatType.monthDisplay).capitalized();

  @override
  String get monthAndYearLabel => _date.toFormattedString(DateFormatType.fullMonthAndYearDisplay).capitalized();

  @override
  String get firstDayOfMonthFormatted => _date.firstDayOfMonth().toFormattedString(DateFormatType.request);

  @override
  String get lastDayOfMonthFormatted => _date.lastDayOfMonth().toFormattedString(DateFormatType.request);
}
