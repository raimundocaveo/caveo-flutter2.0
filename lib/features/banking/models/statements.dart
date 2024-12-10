import 'package:flutter/material.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/utils/constants.dart';

enum StatementType {
  slipPayment,
  incomingPixTransfer,
  outgoingPixTransfer,
}

extension StatementTypeExtension on StatementType {
  String get value {
    switch (this) {
      case StatementType.slipPayment:
        return 'slip_payment';
      case StatementType.incomingPixTransfer:
        return 'incoming_pix_transfer';
      case StatementType.outgoingPixTransfer:
        return 'outgoing_pix_transfer';
    }
  }

  static StatementType fromString(String type) {
    switch (type) {
      case 'slip_payment':
        return StatementType.slipPayment;
      case 'incoming_pix_transfer':
        return StatementType.incomingPixTransfer;
      case 'outgoing_pix_transfer':
        return StatementType.outgoingPixTransfer;
      default:
        throw ArgumentError('Unknown StatementType: $type');
    }
  }

  Color get iconColor {
    switch (this) {
      case StatementType.incomingPixTransfer:
        return AppColors.green;
      case StatementType.outgoingPixTransfer:
        return AppColors.red;
      case StatementType.slipPayment:
      default:
        return AppColors.baseGrey;
    }
  }

  String get icon {
    switch (this) {
      case StatementType.incomingPixTransfer:
      case StatementType.outgoingPixTransfer:
        return Constants.icTransfer;
      case StatementType.slipPayment:
      default:
        return Constants.icCoin;
    }
  }

  String get descriptionPtBr {
    switch (this) {
      case StatementType.incomingPixTransfer:
        return 'Transferência Recebida';
      case StatementType.outgoingPixTransfer:
        return 'Transferência Enviada';
      case StatementType.slipPayment:
        return 'Pagamento de Boleto';
    }
  }

  String get transferTypePtBr {
    switch (this) {
      case StatementType.incomingPixTransfer:
        return 'Pix';
      case StatementType.outgoingPixTransfer:
        return 'Pix';
      case StatementType.slipPayment:
        return 'Pagamento de tributo';
    }
  }
}

class StatementTransactionDetails {
  final String payerAccountBranch;
  final String payerAccountDigit;
  final String payerAccountNumber;
  final String payerDocumentNumber;
  final String payerIspb;
  final String payerName;
  final String receiverAccountBranch;
  final String receiverAccountDigit;
  final String receiverAccountNumber;
  final String receiverConciliationId;
  final String receiverDocumentNumber;
  final String receiverIspb;
  final String receiverName;

  StatementTransactionDetails({
    required this.payerAccountBranch,
    required this.payerAccountDigit,
    required this.payerAccountNumber,
    required this.payerDocumentNumber,
    required this.payerIspb,
    required this.payerName,
    required this.receiverAccountBranch,
    required this.receiverAccountDigit,
    required this.receiverAccountNumber,
    required this.receiverConciliationId,
    required this.receiverDocumentNumber,
    required this.receiverIspb,
    required this.receiverName,
  });

  factory StatementTransactionDetails.fromMap(Map<String, dynamic> map) {
    return StatementTransactionDetails(
      payerAccountBranch: map['payer_account_branch'] ?? '',
      payerAccountDigit: map['payer_account_digit'] ?? '',
      payerAccountNumber: map['payer_account_number'] ?? '',
      payerDocumentNumber: map['payer_document_number'] ?? '',
      payerIspb: map['payer_ispb'] ?? '',
      payerName: map['payer_name'] ?? 'Unknown',
      receiverAccountBranch: map['receiver_account_branch'] ?? '',
      receiverAccountDigit: map['receiver_account_digit'] ?? '',
      receiverAccountNumber: map['receiver_account_number'] ?? '',
      receiverConciliationId: map['receiver_conciliation_id'] ?? '',
      receiverDocumentNumber: map['receiver_document_number'] ?? '',
      receiverIspb: map['receiver_ispb'] ?? '',
      receiverName: map['receiver_name'] ?? 'Unknown',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'payer_account_branch': payerAccountBranch,
      'payer_account_digit': payerAccountDigit,
      'payer_account_number': payerAccountNumber,
      'payer_document_number': payerDocumentNumber,
      'payer_ispb': payerIspb,
      'payer_name': payerName,
      'receiver_account_branch': receiverAccountBranch,
      'receiver_account_digit': receiverAccountDigit,
      'receiver_account_number': receiverAccountNumber,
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

  Statement({
    required this.id,
    required this.createdAt,
    required this.transactedAt,
    required this.transactionAmount,
    required this.type,
    required this.description,
    required this.beneficiaryOrPayerName,
    this.transactionDetails,
    this.barcode,
    this.digitableLine,
  })  : color = type.iconColor,
        icon = type.icon;

  factory Statement.fromMap(Map<String, dynamic> map) {
    final transactionDetails =
        map['transaction_details'] as Map<String, dynamic>;

    return Statement(
      id: map['id'],
      createdAt: DateTime.parse(map['created_at']),
      transactedAt: DateTime.parse(map['transacted_at']),
      transactionAmount: map['transaction_amount'],
      type: StatementTypeExtension.fromString(
          map['source_subtype']['enumerator']),
      description: map['source_subtype']['translation_ptbr'],
      beneficiaryOrPayerName:
          transactionDetails.containsKey('beneficiary_legal_name')
              ? transactionDetails['beneficiary_legal_name']
              : transactionDetails['payer_name'],
      barcode: transactionDetails['barcode'],
      digitableLine: transactionDetails['digitable_line'],
      transactionDetails: transactionDetails.isNotEmpty
          ? StatementTransactionDetails.fromMap(transactionDetails)
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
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
