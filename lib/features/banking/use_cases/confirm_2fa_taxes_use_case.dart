import 'dart:async';

import '../../../api/routes/banking_routes.dart';

abstract class Confirm2faTaxPaymentUseCaseProtocol {
  Future<dynamic> execute({ required String code, required String paymentKey, required String accountId, required String billCode });
}

class Confirm2faTaxPaymentUseCase extends Confirm2faTaxPaymentUseCaseProtocol {
  final BankingRoutesProtocol routes;

  Confirm2faTaxPaymentUseCase({required this.routes});

  @override
  Future<dynamic> execute({ required String code, required String paymentKey, required String accountId, required String billCode }) async {
    return await routes.confirm2faTaxesPayment(
      code: code,
      paymentKey: paymentKey,
      accountId: accountId,
      billCode: billCode
    );
  }
}
