import 'package:flutter/painting.dart';

import '../support/styles/application_colors.dart';
import 'tax.dart';

enum MonthTaxesStatus { paid, waiting, pending, expired }

class MonthTaxes {
  double total;
  List<Tax> taxes;
  double totalPaid;
  double totalPending;
  double totalOverdue;
  double totalWaiting;
  MonthTaxesStatus status;
  String supportLink;

  MonthTaxes.fromMap(Map<String, dynamic> map)
      : total = map['total'].toDouble(),
        totalPaid = map['paidTotal'].toDouble(),
        supportLink = map['supportLink'] ?? '',
        totalOverdue = map['overdueTotal'].toDouble(),
        totalPending = map['pendingTotal'].toDouble(),
        totalWaiting = map['processingPaymentTotal'].toDouble(),
        status = MonthTaxesStatus.values[map['status']],
        taxes = List<Tax>.from(map['taxes'].map((tax) => Tax.fromMap(tax)));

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
