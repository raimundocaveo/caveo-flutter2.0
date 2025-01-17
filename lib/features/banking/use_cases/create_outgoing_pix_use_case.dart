import 'dart:async';

import '../../../api/routes/banking_routes.dart';


abstract class CreateOutgoingPixUseCaseProtocol {
  Future<void> execute(String key);
}

class CreateOutgoingPixUseCase extends CreateOutgoingPixUseCaseProtocol {
  final BankingRoutesProtocol routes;

  CreateOutgoingPixUseCase({required this.routes});

  @override
  Future<void> execute(String key) async {
    return await routes.createOutgoingPix(key);
  }
}
