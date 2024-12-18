import 'dart:async';

import '../../../api/routes/banking_routes.dart';

abstract class Confirm2faPixPaymentUseCaseProtocol {
  Future<dynamic> execute(
      String accountKey, String pixTransferKey, String token);
}

class Confirm2faPixPaymentUseCase extends Confirm2faPixPaymentUseCaseProtocol {
  final BankingRoutesProtocol routes;

  Confirm2faPixPaymentUseCase({required this.routes});

  @override
  Future<dynamic> execute(
      String accountKey, String pixTransferKey, String token) async {
    return await routes.confirm2faPixPayment(accountKey, pixTransferKey, token);
  }
}
