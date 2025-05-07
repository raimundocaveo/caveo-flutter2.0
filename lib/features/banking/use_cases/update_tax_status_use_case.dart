import 'dart:async';

import '../../../api/routes/banking_routes.dart';

abstract class UpdateTaxStatusUseCaseProtocol {
  Future<void> execute({required String taxId});
}

class UpdateTaxStatusUseCase extends UpdateTaxStatusUseCaseProtocol {
  final BankingRoutesProtocol routes;

  UpdateTaxStatusUseCase({required this.routes});

  @override
  Future<void> execute({required String taxId}) async {
    final completer = Completer<Map<String, dynamic>>();

    await routes.updateTaxStatus(
      taxId: taxId,
    );

    await completer.future.timeout(
      const Duration(seconds: 10),
      onTimeout: () => throw TimeoutException('Tax status update timed out'),
    );
  }
}
