import 'dart:async';

import '../../../api/routes/banking_routes.dart';

abstract class GetPaidPaymentsSummaryUseCaseProtocol {
  FutureOr<num> execute();
}

class GetPaidPaymentsSummaryUseCase extends GetPaidPaymentsSummaryUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetPaidPaymentsSummaryUseCase({required this.routes});

  @override
  FutureOr<num> execute() async {
    return await routes.getPaidPaymentsSummary();
  }
}
