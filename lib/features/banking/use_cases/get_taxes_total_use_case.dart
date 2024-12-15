import 'dart:async';

import '../../../api/routes/banking_routes.dart';

abstract class GetTaxesTotalUseCaseProtocol {
  FutureOr<num> execute();
}

class GetTaxesTotalUseCase extends GetTaxesTotalUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetTaxesTotalUseCase({required this.routes});

  @override
  FutureOr<num> execute() async {
    return await routes.getTaxesTotal();
  }
}
