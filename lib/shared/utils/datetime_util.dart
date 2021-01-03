extension DateTimeUtil on DateTime {
  DateTime toDate() {
    return DateTime(year, month, day);
  }

  DateTime firstDayOfWeek() {
    final date = toDate();
    final daysToSubtract = date.weekday == DateTime.sunday ? 0 : date.weekday;
    final day = date.subtract(Duration(days: daysToSubtract));
    return day;
  }

  DateTime lastDayOfWeek() {
    final date = toDate();
    final factor = 6 - date.weekday;

    final day = date.add(Duration(days: factor));
    return day;
  }

  DateTime firstLaborDayOfWeek() {
    final date = toDate();
    final firstDay = date.subtract(Duration(days: date.weekday - 1));
    return firstDay;
  }

  DateTime lastLaborDayOfWeek() {
    final date = toDate();
    final factor = date.weekday - 5;
    final lastDay = date.subtract(Duration(days: factor));
    return lastDay;
  }

  DateTime firstDayOfMonth() {
    return DateTime(year, month, 1);
  }

  DateTime lastDayOfMonth() {
    final day = DateTime(year, month + 1, 0).day;
    return DateTime(year, month, day);
  }

  DateTime subtractMonths({int months}) {
    final date = DateTime(year, month - months, day);
    return date;
  }

  ///Subtract year until moonLanding year 1969
  DateTime subtractYears({int years}) {
    if ((years - year) < 1969)
      throw Exception('Can\'t subtract year to less than 1969.');
    final date = DateTime(year - years, month, day);
    return date;
  }

  DateTime fistDayOfYear() {
    return DateTime(year, 1, 1);
  }

  DateTime lastDayOfYear() {
    return DateTime(year, 12, 31);
  }

  String _twoDigits(int n) {
    if (n >= 10) {
      return '$n';
    }
    return '0$n';
  }

  DateTime getNextDay() {
    final nextDay = add(const Duration(days: 1)).toDate();
    return nextDay;
  }

  String toIsoDateString() {
    final String m = _twoDigits(month);
    final String d = _twoDigits(day);
    return '$year-$m-$d';
  }

  String toIsoMonthString() {
    final String m = _twoDigits(month);
    return '$year-$m';
  }

  String toHourString() {
    final String hh = _twoDigits(hour);
    final String mm = _twoDigits(minute);
    return '$hh:$mm';
  }
}