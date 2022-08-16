import 'package:flutter/painting.dart';

import '../support/styles/application_colors.dart';
import '../support/utils/localize.dart';
import 'tax.dart';

enum MonthTaxesStatus { paid, partial, pending }

class MonthTaxes {
  double total;
  List<Tax> taxes;
  double totalPaid;
  double totalPending;
  MonthTaxesStatus status;

  MonthTaxes.fromMap(Map<String, dynamic> map)
      : total = map['total'].toDouble(),
        totalPaid = map['paidTotal'].toDouble(),
        totalPending = map['pendingTotal'].toDouble(),
        status = MonthTaxesStatus.values[map['status']],
        taxes = List<Tax>.from(map['taxes'].map((tax) => Tax.fromMap(tax)));

  String get statusName {
    final l10n = Localize.instance.l10n;

    switch (status) {
      case MonthTaxesStatus.paid:
        return l10n.paid;
      case MonthTaxesStatus.partial:
        return l10n.partialPayment;
      case MonthTaxesStatus.pending:
        return l10n.pending;
    }
  }

  Color get statusColor {
    switch (status) {
      case MonthTaxesStatus.paid:
        return ApplicationColors.green;
      case MonthTaxesStatus.partial:
        return ApplicationColors.darkGray;
      case MonthTaxesStatus.pending:
        return ApplicationColors.lightRed;
    }
  }
}
