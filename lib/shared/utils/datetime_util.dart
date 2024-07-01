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
    return DateTime(year, month);
  }

  DateTime lastDayOfMonth() {
    final day = DateTime(year, month + 1, 0).day;
    return DateTime(year, month, day);
  }

  DateTime subtractMonths({required int months}) {
    final date = DateTime(year, month - months, day);
    return date;
  }

  ///Subtract year until moonLanding year 1969
  DateTime subtractYears({required int years}) {
    if ((years - year) < 1969) {
      throw Exception('Can\'t subtract year to less than 1969.');
    }
    final date = DateTime(year - years, month, day);
    return date;
  }

  DateTime addYears(int years) {
    return add(Duration(days: 365 * years));
  }

  DateTime fistDayOfYear() {
    return DateTime(year);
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
    final m = _twoDigits(month);
    final d = _twoDigits(day);
    return '$year-$m-$d';
  }

  String toIsoMonthString() {
    final m = _twoDigits(month);
    return '$year-$m';
  }

  String toHourString() {
    final hh = _twoDigits(hour);
    final mm = _twoDigits(minute);
    return '$hh:$mm';
  }

  // Scheduling
  bool isWeekend() {
    return weekday == DateTime.saturday || weekday == DateTime.sunday;
  }

  bool isMonday() {
    return weekday == DateTime.monday;
  }

  bool isSameDayAs(DateTime date) {
    return isAtSameMomentAs(DateTime(date.year, date.month, date.day));
  }

  bool isMondaySelectedFromWeekend() {
    final date = this;

    final currentDateBRT = DateTime.now().toUtc().subtract(const Duration(hours: 3));
    return currentDateBRT.isWeekend() && date.isMonday();
  }

  bool isTomorrowAfterEndTime({required int endTime}) {
    final date = this;

    final currentDateBRT = DateTime.now().toUtc().subtract(const Duration(hours: 3));
    final isAfterEndTime = currentDateBRT.hour >= endTime;

    final tomorrow = currentDateBRT.getNextDay();
    final isTomorrow = date.isSameDayAs(tomorrow);

    return isTomorrow && isAfterEndTime;
  }
}
