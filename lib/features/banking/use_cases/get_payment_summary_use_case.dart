import 'dart:async';

import '../../../api/routes/banking_routes.dart';

class PaymentSummary {
  final num das;
  final num inss;
  final num csll;
  final num irpj;
  final num iss;
  final num irrf;
  final num cofins;
  final num pis;
  final num tfe;
  final num total;
  
  PaymentSummary({
    required this.das,
    required this.inss,
    required this.csll,
    required this.irpj,
    required this.iss,
    required this.irrf,
    required this.cofins,
    required this.pis,
    required this.tfe,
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
    
    return PaymentSummary(
      das: response['das'],
      inss: response['inss'],
      csll: response['csll'],
      irpj: response['irpj'],
      iss: response['iss'],
      irrf: response['irrf'],
      cofins: response['cofins'],
      pis: response['pis'],
      tfe: response['tfe'],
      total: response['total'],
    );
  }
}
