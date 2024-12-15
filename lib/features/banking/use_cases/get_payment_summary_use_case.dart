import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../api/routes/banking_routes.dart';

class PaymentSummary {
  final num das;
  final num inss;
  final num total;

  PaymentSummary({
    required this.das,
    required this.inss,
    required this.total,
  });
}

abstract class GetPaymentSummaryUseCaseProtocol {
  FutureOr<PaymentSummary> execute();
}

class GetPaymentSummaryUseCase extends GetPaymentSummaryUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetPaymentSummaryUseCase({required this.routes});

  @override
  FutureOr<PaymentSummary> execute() async {
    // Fetch the response from the API
    final response = await routes.getPaymentSummary();

    // Log the response for debugging
    debugPrint('data: $response');
    
    return PaymentSummary(
      das: response['das'],
      inss: response['inss'],
      total: response['total'],
    );
  }
}
