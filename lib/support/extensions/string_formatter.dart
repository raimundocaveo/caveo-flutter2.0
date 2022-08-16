import 'package:intl/intl.dart';

extension StringFormatter on String {
  String capitalized() {
    return replaceFirst(this[0], this[0].toUpperCase());
  }

  String fromDateFormatted() {
    final dateTime = DateTime.parse(this);
    final formatter = DateFormat('dd/MM/yyyy', 'pt_BR');

    return formatter.format(dateTime);
  }
}
