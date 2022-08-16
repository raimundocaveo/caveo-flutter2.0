import 'package:intl/intl.dart';

extension DateTimeFormatter on DateTime {
  String monthName() {
    final formatter = DateFormat(DateFormat.MONTH, 'pt_BR');
    return formatter.format(this);
  }

  String formatted() {}
}
