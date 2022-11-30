import 'package:intl/intl.dart';

extension DateTimeFormatter on DateTime {
  String monthName() {
    final formatter = DateFormat(DateFormat.MONTH, 'pt_BR');
    return formatter.format(this);
  }

  String get shortMonthName {
    final formatter = DateFormat.MMM('pt_BR');
    return formatter.format(this);
  }

  String yyyyMMdd() {
    final formatter = DateFormat('yyyy-MM-dd');
    return formatter.format(this);
  }

  String yMd() {
    final formatter = DateFormat.yMd('pt-BR');
    return formatter.format(this);
  }
}
