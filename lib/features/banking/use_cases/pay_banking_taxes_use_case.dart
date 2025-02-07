import 'dart:async';

import '../../../api/routes/banking_routes.dart';
import '../models/multiple_payments_response.dart';

class PayBankingTax {
  final String? paymentKey;
  final String? requestControlKey;
  final String? payerName;
  final String? payerDocumentNumber;
  final String? sourceAccountKey;
  final String? transactionKey;
  final String? transactionRevertKey;
  final double? paidAmount;
  final DateTime? paymentDate;
  final String? paymentType;
  final Map<String, dynamic>? collectionSlip;
  final String? paymentStatus;

  PayBankingTax({
    this.paymentKey,
    this.requestControlKey,
    this.payerName,
    this.payerDocumentNumber,
    this.sourceAccountKey,
    this.transactionKey,
    this.transactionRevertKey,
    this.paidAmount,
    this.paymentDate,
    this.paymentType,
    this.collectionSlip,
    this.paymentStatus,
  });

  factory PayBankingTax.fromJson(Map<String, dynamic> json) {
    return PayBankingTax(
      paymentKey: json['payment_key'] ?? '',
      requestControlKey: json['request_control_key'] ?? '',
      payerName: json['payer_name'] ?? '',
      payerDocumentNumber: json['payer_document_number'] ?? '',
      sourceAccountKey: json['source_account_key'] ?? '',
      transactionKey: json['transaction_key'] ?? '',
      transactionRevertKey: json['transaction_revert_key'] ?? '',
      paidAmount: json['paid_amount'] ?? '',
      paymentDate: json['payment_date'] != null
          ? DateTime.parse(json['payment_date'])
          : null,
      paymentType: json['payment_type'] ?? '',
      collectionSlip: json['collection_slip'] ?? '',
      paymentStatus: json['payment_status'] ?? '',
    );
  }
}

abstract class PayBankingTaxesUseCaseProtocol {
  Future<PayBankingTax> execute({
    required digitableLine,
    required paymentAmount,
    required approverDocumentNumber,
  });
  Future<List<MultiplePaymentsResponse>> executeMultiple({
    required List<int> taxIds,
  });
}

class PayBankingTaxesUseCase extends PayBankingTaxesUseCaseProtocol {
  final BankingRoutesProtocol routes;

  PayBankingTaxesUseCase({required this.routes});

  @override
  Future<PayBankingTax> execute({
    required digitableLine,
    required paymentAmount,
    required approverDocumentNumber,
  }) async {
    final response = await routes.payTaxes(
      digitableLine: digitableLine,
      paymentAmount: paymentAmount,
      approverDocumentNumber: approverDocumentNumber,
    );
    
    return PayBankingTax.fromJson(response);
  }

  @override
  Future<List<MultiplePaymentsResponse>> executeMultiple({
    required List<int> taxIds,
  }) async {
    final response = await routes.payMultipleTaxes(taxIds: taxIds);

    return response.map<MultiplePaymentsResponse>(
      (json) => MultiplePaymentsResponse.fromJson(json),
    ).toList();
  }
}
