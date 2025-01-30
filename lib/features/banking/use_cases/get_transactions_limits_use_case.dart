import 'dart:async';

import '../../../api/routes/banking_routes.dart';
import '../models/transactions_limits.dart';

abstract class GetTransactionsLimitsUseCaseProtocol {
  FutureOr<TransactionsLimits> execute();
}

class GetTransactionsLimitsUseCase extends GetTransactionsLimitsUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetTransactionsLimitsUseCase({required this.routes});

  @override
  FutureOr<TransactionsLimits> execute() async {
    final response = await routes.getTransactionsLimits();
    return TransactionsLimits.fromJson(response);
  }
}
