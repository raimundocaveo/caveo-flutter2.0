import 'package:flutter/painting.dart';

import '../shared/models/empresa_model.dart';
import '../support/styles/app_colors.dart';
import '../support/utils/localize.dart';

enum TaxStatus { paid, waiting, pending, expired, processing }

String getStatusText(TaxStatus? status) {
  switch (status) {
    case TaxStatus.pending:
      return 'PENDENTE';
    case TaxStatus.expired:
      return 'VENCIDO';
    case TaxStatus.waiting:
      return 'AGUARDANDO_APROVACAO';
    case TaxStatus.paid:
      return 'PAGO';
    case TaxStatus.processing:
      return 'PROCESSANDO';
    default:
      return 'Desconhecido';
  }
}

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
  DateTime? paymentDeadline;
  TaxStatus status;
  int enterpriseId;
  bool enterprisePaymentVerified;
  bool accountantPaymentVerified;
  Empresa? enterprise;
  String type;
  DateTime? paymentDate;

  Tax.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        year = map['year'],
        file = map['file'],
        month = map['month'],
        issuer = map['issuer'],
        billCode = map['billCode'],
        deadline = map['deadline'],
        paymentDeadline = map['deadline'] == null
            ? null
            : DateTime.parse(map['deadline']),
        value = (map['value'] ?? 0).toDouble(),
        enterpriseId = map['enterpriseId'],
        type = map['documentType'],
        status = TaxStatus.values[map['status']],
        enterprise = map['enterprise'] == null
            ? map['enterprise']
            : Empresa.fromJson(map['enterprise']),
        reissue = map['reissue'] == 0 ? false : true,
        enterprisePaymentVerified =
            map['enterprisePaymentVerified'] == 0 ? false : true,
        accountantPaymentVerified =
            map['accountantPaymentVerified'] == 0 ? false : true,
        paymentDate = map['paymentDate'] == null
            ? null
            : DateTime.parse(map['paymentDate']);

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
        return AppColors.green.withOpacity(0.051);
      case TaxStatus.waiting:
        return AppColors.blue01.withOpacity(0.051);
      case TaxStatus.expired:
        return AppColors.lightRed.withOpacity(0.051);
      case TaxStatus.pending:
        return AppColors.yellow.withOpacity(0.05);
      case TaxStatus.processing:
        return AppColors.blue01.withOpacity(0.051);
    }
  }

  Color get statusNameColor {
    switch (status) {
      case TaxStatus.paid:
        return AppColors.green;
      case TaxStatus.waiting:
        return AppColors.blue01;
      case TaxStatus.expired:
        return AppColors.lightRed;
      case TaxStatus.pending:
        return AppColors.yellow;
      case TaxStatus.processing:
        return AppColors.blue01;
    }
  }
}
