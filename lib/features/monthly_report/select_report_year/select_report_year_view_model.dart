import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import 'select_report_year_view_controller.dart';

class SelectReportYearViewModel extends SelectReportYearProtocol {
  DateTime? _oldDate;
  final _maxMonthNumber = 12;
  var _currentDate = DateTime.now();

  @override
  String get year => _currentDate.year.toString();

  @override
  bool get isSameYear => _currentDate.year == DateTime.now().year;

  @override
  int get calendarLength {
    final lastMonth = _currentDate.month - 1;

    if (_currentDate.year == DateTime.now().year) return lastMonth;

    return _maxMonthNumber;
  }

  @override
  void didTapMonth({required int monthNumber}) {
    onTapMonth?.call(DateTime(_currentDate.year, monthNumber));
  }

  @override
  String monthLabel({required int monthNumber}) {
    return DateTime(_currentDate.year, monthNumber).monthName().capitalized();
  }

  @override
  void didTapLastYear() {
    _currentDate = DateTime(_currentDate.year - 1, _maxMonthNumber);
    _oldDate = _currentDate;
    notifyListeners();
  }

  @override
  void didTapNextYear() {
    final newDate = DateTime.now();

    if (!isSameYear) {
      if (_currentDate.year == newDate.year) {
        _oldDate = _currentDate;
      }
      _currentDate = DateTime(_currentDate.year + 1, newDate.month);

      notifyListeners();
    }
  }
}
