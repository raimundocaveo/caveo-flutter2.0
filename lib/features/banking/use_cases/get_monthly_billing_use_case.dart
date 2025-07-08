import 'dart:async';

import '../../../api/routes/banking_routes.dart';

abstract class GetMonthlyBillingUseCaseProtocol {
  Future<double> execute({
    required String enterpriseId,
    required String date,
  });
}

class GetMonthlyBillingUseCase extends GetMonthlyBillingUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetMonthlyBillingUseCase({required this.routes});

  @override
  Future<double> execute({
    required String enterpriseId,
    required String date,
  }) async {
    final response = await routes
        .getMonthlyBilling(
          enterpriseId: enterpriseId,
          date: date,
        )
        .timeout(
          const Duration(seconds: 10),
          onTimeout: () =>
              throw TimeoutException('Timeout while getting monthly billing'),
        );

    final currentBilling =
        double.tryParse(response['currentBilling'].toString()) ?? 0.0;

    return currentBilling.toDouble();
  }
}
