import 'dart:async';


import '../../../api/routes/banking_routes.dart';

abstract class StartPixClaimUseCaseUseCaseProtocol {
  Future<dynamic> execute({required String pixCnpjKey});
}

class StartPixClaimUseCaseUseCase extends StartPixClaimUseCaseUseCaseProtocol {
  final BankingRoutesProtocol routes;

  StartPixClaimUseCaseUseCase({required this.routes});

  @override
  Future<dynamic> execute({required String pixCnpjKey}) async {
    return await routes.startCnpjPixClaim(pixCnpjKey: pixCnpjKey);
  }
}
