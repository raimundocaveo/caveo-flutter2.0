import 'dart:async';

import '../../../api/routes/banking_routes.dart';

abstract class Confirm2faTaxPaymentUseCaseProtocol {
  Future<dynamic> execute(String code, String paymentKey, String accountId);
}

class Confirm2faTaxPaymentUseCase extends Confirm2faTaxPaymentUseCaseProtocol {
  final BankingRoutesProtocol routes;

  Confirm2faTaxPaymentUseCase({required this.routes});

  @override
  Future<dynamic> execute(String code, String paymentKey, String accountId) async {
    return await routes.confirm2faTaxesPayment(code, paymentKey, accountId);
  }
}
