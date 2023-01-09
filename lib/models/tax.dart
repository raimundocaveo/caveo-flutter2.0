import 'package:flutter/painting.dart';

import '../shared/models/empresa_model.dart';
import '../support/styles/application_colors.dart';
import '../support/utils/localize.dart';

enum TaxStatus { paid, waiting, pending, expired, processing }

class Tax {
  int id;
  String year;
  String file;
  bool reissue;
  String month;
  double value;
  String issuer;
  String billCode;
  String deadline;
  TaxStatus status;
  int enterpriseId;
  bool enterprisePaymentVerified;
  bool accountantPaymentVerified;
  Empresa? enterprise;
  String type;

  Tax.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        year = map['year'],
        file = map['file'],
        month = map['month'],
        issuer = map['issuer'],
        billCode = map['billCode'],
        deadline = map['deadline'],
        value = (map['value'] ?? 0).toDouble(),
        enterpriseId = map['enterpriseId'],
        type = map['documentType'],
        status = TaxStatus.values[map['status']],
        enterprise = map['enterprise'] == null ? map['enterprise'] : Empresa.fromJson(map['enterprise']),
        reissue = map['reissue'] == 0 ? false : true,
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
        return l10n.paid;
      case TaxStatus.waiting:
        return l10n.waiting;
      case TaxStatus.processing:
        return l10n.waiting;
    }
  }

  Color get statusColor {
    switch (status) {
      case TaxStatus.paid:
        return ApplicationColors.green;
      case TaxStatus.waiting:
        return ApplicationColors.baseBlue02;
      case TaxStatus.expired:
        return ApplicationColors.lightRed;
      case TaxStatus.pending:
        return ApplicationColors.yellow;
      case TaxStatus.processing:
        return ApplicationColors.baseBlue01;
    }
  }
}
