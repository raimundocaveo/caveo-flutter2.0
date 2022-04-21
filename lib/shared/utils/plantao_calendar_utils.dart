
import 'dart:collection';

import 'package:table_calendar/table_calendar.dart';

import '../models/servico_model.dart';

final kEvents = LinkedHashMap<DateTime, List<Servico>>(
  equals: isSameDay,
  hashCode: getHashCode,
)..addAll(_kEventSource);

//final _kEventSource = {kToday : [Event('Plantão ', 'R\$ 1.230,00', 'PAGO', Color(0xff44c664))]};


final _kEventSource = { for (var item in List.generate(50, (index) => index)) DateTime.utc(kFirstDay.year, kFirstDay.month, item * 5) : List.generate(
        item % 2 + 1, (index) => Servico(descricao: 'Plantão ', valorServico: 1230.4, cor: 'branco')) };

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

