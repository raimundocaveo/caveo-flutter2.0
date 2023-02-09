import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import 'select_report_year_view_controller.dart';

class SelectReportYearViewModel extends SelectReportYearProtocol {
  DateTime? oldDate;
  final _maxMonthNumber = 12;
  var _currentDate = DateTime.now();

  @override
  String get year => _currentDate.year.toString();

  @override
  int get calenderSize => _monthNumberLenght();

  @override
  void didTapMonth(int index) {
    onTapMonth?.call(DateTime(_currentDate.year, index + 1));
  }

  @override
  String monthLabel(int index) {
    return DateTime(_currentDate.year, index + 1).monthName().capitalized();
  }

  @override
  void didTapLastYear() {
    _currentDate = DateTime(_currentDate.year - 1, _maxMonthNumber);
    oldDate = _currentDate;
    notifyListeners();
  }

  @override
  void didTapNextYear() {
    final newDate = DateTime.now();

    if (oldDate?.year != newDate.year) {
      _currentDate = newDate;
      oldDate = null;
    } else {
      _currentDate = DateTime(_currentDate.year + 1, _maxMonthNumber);
      oldDate = _currentDate;
    }

    notifyListeners();
  }

  int _monthNumberLenght() {
    if (oldDate == null) {
      return _currentDate.month - 1;
    }

    return oldDate?.month ?? 0;
  }
}
