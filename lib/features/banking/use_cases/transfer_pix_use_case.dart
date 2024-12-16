import 'dart:async';

import 'package:flutter/material.dart';

import '../../../api/routes/banking_routes.dart';

class TransferPixResponse {
  final DateTime? createdAt;
  final String? endToEndId;
  final String? pixTransferKey;
  final String? pixTransferStatus;
  final String? requestControlKey;
  final String? transactionKey;

  TransferPixResponse({
    this.createdAt,
    this.endToEndId,
    this.pixTransferKey,
    this.pixTransferStatus,
    this.requestControlKey,
    this.transactionKey,
  });

  factory TransferPixResponse.fromJson(Map<String, dynamic> json) {
    return TransferPixResponse(
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      endToEndId: json['end_to_end_id'],
      pixTransferKey: json['pix_transfer_key'],
      pixTransferStatus: json['pix_transfer_status'],
      requestControlKey: json['request_control_key'],
      transactionKey: json['transaction_key'],
    );
  }
}

abstract class TransferPixUseCaseProtocol {
  Future<TransferPixResponse> execute(
    String requestControlKey,
    String pixTransferType,
    String targetPixKey,
    num transactionAmount,
    String endToEndId,
    String pixMessage,
    Map<String, dynamic> tfaInfo,
  );
}

class TransferPixUseCase extends TransferPixUseCaseProtocol {
  final BankingRoutesProtocol routes;

  TransferPixUseCase({required this.routes});

  @override
  Future<TransferPixResponse> execute(
    String requestControlKey,
    String pixTransferType,
    String targetPixKey,
    num transactionAmount,
    String endToEndId,
    String pixMessage,
    Map<String, dynamic> tfaInfo,
  ) async {
    final response = await routes.transferPix(
      requestControlKey,
      pixTransferType,
      targetPixKey,
      transactionAmount,
      endToEndId,
      pixMessage,
      tfaInfo,
    );

    debugPrint('TransferPixResponse: $response');

    return TransferPixResponse.fromJson(response);
  }
}
