import 'dart:collection';

import 'package:table_calendar/table_calendar.dart';

import '../../../../models/servico_model.dart';

class CalendarController {
  final DateTime? firstDay;
  final DateTime? lastDay;
  CalendarController({this.firstDay, this.lastDay}) {
    final firstDate = firstDay;
    final lastDate = lastDay;
    if (firstDate != null) kFirstDay = firstDate;
    if (lastDate != null) kLastDay = lastDate;
  }

  LinkedHashMap convertListOfServices({List<Servico>? listServices}) {
    final kEventSource = {
      for (var item in listServices!)
        DateTime.parse(item.data!): listServices.where((element) => element.data == item.data).toList()
    };

    return LinkedHashMap<DateTime, List<Servico>>(
      equals: isSameDay,
      hashCode: getHashCode,
    )..addAll(kEventSource);
  }

  static int getHashCode(DateTime key) {
    return key.day * 1000000 + key.month * 10000 + key.year;
  }

  List<DateTime> daysInRange(DateTime first, DateTime last) {
    final dayCount = last.difference(first).inDays + 3;
    return List.generate(
      dayCount,
      (index) => DateTime.utc(first.year, first.month, first.day + index),
    );
  }

  static final kToday = DateTime.now();
  DateTime kFirstDay = DateTime(kToday.year, kToday.month - 3, kToday.day);
  DateTime kLastDay = DateTime(kToday.year, kToday.month + 3, kToday.day);
}
