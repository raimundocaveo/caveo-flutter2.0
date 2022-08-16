import 'package:flutter/painting.dart';

import '../support/styles/application_colors.dart';
import '../support/utils/localize.dart';

enum TaxStatus { pending, paid, waiting, expired }

class Tax {
  int id;
  String year;
  String file;
  String month;
  double value;
  String issuer;
  String billCode;
  String deadline;
  TaxStatus status;
  int enterpriseId;
  bool enterprisePaymentVerified;
  bool accountantPaymentVerified;

  Tax.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        year = map['year'],
        file = map['file'],
        month = map['month'],
        issuer = map['issuer'],
        billCode = map['billCode'],
        deadline = map['deadline'],
        value = map['value'].toDouble(),
        enterpriseId = map['enterpriseId'],
        status = TaxStatus.values[map['status']],
        enterprisePaymentVerified = map['enterprisePaymentVerified'] == 0 ? false : true,
        accountantPaymentVerified = map['accountantPaymentVerified'] == 0 ? false : true;

  String get statusName {
    final l10n = Localize.instance.l10n;

    switch (status) {
      case TaxStatus.pending:
        return l10n.pending;
      case TaxStatus.expired:
        return l10n.overdue;
      case TaxStatus.paid:
      case TaxStatus.waiting:
        return l10n.paid;
    }
  }

  Color get statusColor {
    switch (status) {
      case TaxStatus.paid:
      case TaxStatus.waiting:
        return ApplicationColors.green;
      default:
        return ApplicationColors.lightRed;
    }
  }
}
