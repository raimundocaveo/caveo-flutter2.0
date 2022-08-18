import 'package:flutter/painting.dart';

import '../support/styles/application_colors.dart';
import '../support/utils/localize.dart';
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

  MonthTaxes.fromMap(Map<String, dynamic> map)
      : total = map['total'].toDouble(),
        totalPaid = map['paidTotal'].toDouble(),
        totalOverdue = map['overdueTotal'].toDouble(),
        totalPending = map['pendingTotal'].toDouble(),
        totalWaiting = map['processingPaymentTotal'].toDouble(),
        status = MonthTaxesStatus.values[map['status']],
        taxes = List<Tax>.from(map['taxes'].map((tax) => Tax.fromMap(tax)));

  String get statusName {
    final l10n = Localize.instance.l10n;

    switch (status) {
      case MonthTaxesStatus.paid:
        return l10n.paid;
      case MonthTaxesStatus.waiting:
        return l10n.waiting;
      case MonthTaxesStatus.expired:
        return l10n.overdue;
      case MonthTaxesStatus.pending:
        return l10n.open;
    }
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
