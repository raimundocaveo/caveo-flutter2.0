import 'package:flutter/painting.dart';
import 'package:intl/intl.dart';

import '../support/styles/application_colors.dart';
import 'month_taxes.dart';

class MonthTaxesSimple {
  int year;
  int month;
  double total;
  MonthTaxesStatus status;

  MonthTaxesSimple.fromMap(Map<String, dynamic> map)
      : month = map['month'],
        year = int.parse(map['year']),
        total = map['total'].toDouble(),
        status = MonthTaxesStatus.values.elementAt(map['status']);

  String get monthName {
    return DateFormat(DateFormat.MONTH, 'pt_BR').format(DateTime(year, month));
  }

  Color get statusColor {
    switch (status) {
      case MonthTaxesStatus.paid:
        return ApplicationColors.green;
      case MonthTaxesStatus.waiting:
        return ApplicationColors.baseBlue02;
      case MonthTaxesStatus.expired:
        return ApplicationColors.lightRed;
      case MonthTaxesStatus.pending:
        return ApplicationColors.yellow;
    }
  }
}
