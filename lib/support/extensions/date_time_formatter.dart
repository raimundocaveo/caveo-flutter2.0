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

enum DateFormatType {
  request,
  longDisplay,
  shortDisplay,
  monthDisplay,
  monthDayDisplay,
  dayOfWeekDisplay,
  fullMonthAndYearDisplay,
}

extension DateFormatExtension on DateFormatType {
  String get format {
    switch (this) {
      case DateFormatType.request:
        return 'yyyy-MM-dd';
      case DateFormatType.dayOfWeekDisplay:
        return 'EEEE';
      case DateFormatType.longDisplay:
        return 'MMMM dd, yyyy';
      case DateFormatType.shortDisplay:
        return 'dd/MM/yyyy';
      case DateFormatType.monthDisplay:
        return 'MMM';
      case DateFormatType.monthDayDisplay:
        return 'MMM dd';
      case DateFormatType.fullMonthAndYearDisplay:
        return 'yMMMM';
    }
  }
}

extension DateFormatter on DateTime {
  String toFormattedString(DateFormatType type) {
    return DateFormat(type.format, 'pt-BR').format(this);
  }
}

extension DateExtension on String {
  DateTime toDate() {
    return DateTime.parse(this).toLocal();
  }
}
