import 'package:flutter/material.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/utils/constants.dart';

enum StatementType {
  pixDeposit,
  pixWithdrawal,
  bankSlipCovenantPayment,
  internalFundsTransfer,
  bankSlipCovenantPaymentReversal,
  unknown,
}

extension StatementTypeExtension on StatementType {
  String get value {
    switch (this) {
      case StatementType.pixDeposit:
        return 'pix_deposit';
      case StatementType.pixWithdrawal:
        return 'pix_withdrawal';
      case StatementType.bankSlipCovenantPayment:
        return 'bank_slip_covenant_payment';
      case StatementType.bankSlipCovenantPaymentReversal:
        return 'bank_slip_covenant_payment_reversal';
      case StatementType.internalFundsTransfer:
        return 'internal_funds_transfer';
      case StatementType.unknown:
        return 'unknown';
    }
  }

  static StatementType fromString(String type) {
    switch (type) {
      case 'pix_deposit':
        return StatementType.pixDeposit;
      case 'pix_withdrawal':
        return StatementType.pixWithdrawal;
      case 'bank_slip_covenant_payment':
        return StatementType.bankSlipCovenantPayment;
      case 'bank_slip_covenant_payment_reversal':
        return StatementType
            .bankSlipCovenantPaymentReversal; // Reversal treated as payment
      case 'internal_funds_transfer':
        return StatementType
            .internalFundsTransfer; // Reversal treated as payment
      default:
        return StatementType.unknown;
    }
  }

  Color get iconColor {
    switch (this) {
      case StatementType.pixDeposit:
        return AppColors.green;
      case StatementType.pixWithdrawal:
        return AppColors.red;
      case StatementType.bankSlipCovenantPayment:
        return AppColors.blue;
      case StatementType.internalFundsTransfer:
        return AppColors.baseGrey;
      default:
        return AppColors.baseGrey;
    }
  }

  String get icon {
    switch (this) {
      case StatementType.pixDeposit:
      case StatementType.pixWithdrawal:
      case StatementType.internalFundsTransfer:
        return Constants.icTransfer;
      case StatementType.bankSlipCovenantPayment:
        return Constants.icCoin;
      default:
        return Constants.icCoin;
    }
  }

  String get descriptionPtBr {
    switch (this) {
      case StatementType.bankSlipCovenantPayment:
        return 'Pagamento de Boleto';
      case StatementType.pixDeposit:
        return 'Transferência Recebida';
      case StatementType.pixWithdrawal:
        return 'Transferência Enviada';
      case StatementType.bankSlipCovenantPaymentReversal:
        return 'Estorno de Pagamento';
      case StatementType.internalFundsTransfer:
        return 'Transferência Interna';
      case StatementType.unknown:
        return '-';
    }
  }

  String get transferTypePtBr {
    switch (this) {
      case StatementType.bankSlipCovenantPayment:
        return 'Pagamento de tributo';
      case StatementType.pixDeposit:
        return 'Pix';
      case StatementType.pixWithdrawal:
        return 'Pix';
      case StatementType.bankSlipCovenantPaymentReversal:
        return 'Estorno de pagamento';
      case StatementType.internalFundsTransfer:
        return 'Pix';
      case StatementType.unknown:
        return '-';
    }
  }
}

class StatementTransactionDetails {
  final String endToEndId;
  final String payerAccountBranch;
  final String payerAccountDigit;
  final String payerAccountNumber;
  final String payerDocumentNumber;
  final String payerIspb;
  final String payerName;
  final String receiverConciliationId;
  final String receiverDocumentNumber;
  final String receiverIspb;
  final String receiverName;

  StatementTransactionDetails({
    required this.endToEndId,
    required this.payerAccountBranch,
    required this.payerAccountDigit,
    required this.payerAccountNumber,
    required this.payerDocumentNumber,
    required this.payerIspb,
    required this.payerName,
    required this.receiverConciliationId,
    required this.receiverDocumentNumber,
    required this.receiverIspb,
    required this.receiverName,
  });

  factory StatementTransactionDetails.fromMap(Map<String, dynamic> map) {
    return StatementTransactionDetails(
      endToEndId: map['end_to_end_id'] ?? '',
      payerAccountBranch: map['payer_account_branch'] ?? '',
      payerAccountDigit: map['payer_account_digit'] ?? '',
      payerAccountNumber: map['payer_account_number'] ?? '',
      payerDocumentNumber: map['payer_document_number'] ?? '',
      payerIspb: map['payer_ispb'] ?? '',
      payerName: map['payer_name'] ?? 'Unknown',
      receiverConciliationId: map['receiver_conciliation_id'] ?? '',
      receiverDocumentNumber: map['receiver_document_number'] ?? '',
      receiverIspb: map['receiver_ispb'] ?? '',
      receiverName: map['receiver_name'] ?? 'Unknown',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'end_to_end_id': endToEndId,
      'payer_account_branch': payerAccountBranch,
      'payer_account_digit': payerAccountDigit,
      'payer_account_number': payerAccountNumber,
      'payer_document_number': payerDocumentNumber,
      'payer_ispb': payerIspb,
      'payer_name': payerName,
      'receiver_conciliation_id': receiverConciliationId,
      'receiver_document_number': receiverDocumentNumber,
      'receiver_ispb': receiverIspb,
      'receiver_name': receiverName,
    };
  }
}

class Statement {
  final String id;
  final DateTime createdAt;
  final DateTime transactedAt;
  final num transactionAmount;
  final StatementType type;
  final String description;
  final String beneficiaryOrPayerName;
  final String? barcode;
  final String? digitableLine;
  final Color color;
  final String icon;
  final StatementTransactionDetails? transactionDetails;
  final String transactionKey;

  Statement({
    required this.id,
    required this.createdAt,
    required this.transactedAt,
    required this.transactionAmount,
    required this.type,
    required this.description,
    required this.beneficiaryOrPayerName,
    required this.transactionKey,
    this.transactionDetails,
    this.barcode,
    this.digitableLine,
  })  : color = type.iconColor,
        icon = type.icon;

  factory Statement.fromMap(Map<String, dynamic> map) {
    final transactionDetails = map['transaction_details'] ?? {};

    return Statement(
      id: map['transaction_key'] ?? '',
      createdAt: DateTime.parse(map['created_at']),
      transactedAt: DateTime.parse(map['transacted_at']),
      transactionAmount: map['transaction_amount'],
      type: StatementTypeExtension.fromString(
          map['source_subtype']['enumerator']),
      description: map['source_subtype']['translation_ptbr'],
      beneficiaryOrPayerName: transactionDetails.containsKey('payer_name')
          ? transactionDetails['payer_name']
          : transactionDetails['collection_name'],
      barcode: transactionDetails['barcode'],
      digitableLine: transactionDetails['digitable_line'],
      transactionDetails: transactionDetails.isNotEmpty
          ? StatementTransactionDetails.fromMap(transactionDetails)
          : null,
      transactionKey: map['transaction_key'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'transaction_key': id,
      'created_at': createdAt.toIso8601String(),
      'transacted_at': transactedAt.toIso8601String(),
      'transaction_amount': transactionAmount,
      'source_subtype': {
        'enumerator': type.value,
        'translation_ptbr': description,
      },
      'transaction_details': transactionDetails?.toMap() ?? {},
    };
  }
}
