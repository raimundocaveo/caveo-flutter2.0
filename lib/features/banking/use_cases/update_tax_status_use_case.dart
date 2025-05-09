import 'dart:async';

import '../../../api/routes/banking_routes.dart';

abstract class UpdateTaxStatusUseCaseProtocol {
  Future<void> execute({required double taxId});
}

class UpdateTaxStatusUseCase extends UpdateTaxStatusUseCaseProtocol {
  final BankingRoutesProtocol routes;

  UpdateTaxStatusUseCase({required this.routes});

  @override
Future<void> execute({required double taxId}) async {
    await routes
        .updateTaxStatus(
          taxId: taxId,
        )
        .timeout(
          const Duration(seconds: 10),
          onTimeout: () =>
              throw TimeoutException('Tax status update timed out'),
        );
  }
}
