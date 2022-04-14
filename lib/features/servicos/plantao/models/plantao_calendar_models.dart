
import 'dart:collection';
import 'dart:ui';

import 'package:table_calendar/table_calendar.dart';

class Event {
  final String title;
  final String price;
  final String status;
  final Color color;

  const Event(this.title, this.price, this.status, this.color);

  @override
  String toString() => title;
}

final kEvents = LinkedHashMap<DateTime, List<Event>>(
  equals: isSameDay,
  hashCode: getHashCode,
)..addAll(_kEventSource);

final _kEventSource = {kToday : [Event('Plantão ', 'R\$ 1.230,00', 'PAGO', Color(0xff44c664))]};

int getHashCode(DateTime key) {
  return key.day * 1000000 + key.month * 10000 + key.year;
}

List<DateTime> daysInRange(DateTime first, DateTime last) {
  final dayCount = last.difference(first).inDays + 1;
  return List.generate(
    dayCount,
        (index) => DateTime.utc(first.year, first.month, first.day + index),
  );
}

final kToday = DateTime.now();
final kFirstDay = DateTime(kToday.year, kToday.month - 3, kToday.day);
final kLastDay = DateTime(kToday.year, kToday.month + 3, kToday.day);
