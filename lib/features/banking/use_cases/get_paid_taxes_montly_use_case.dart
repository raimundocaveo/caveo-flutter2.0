import 'dart:async';

import '../../../api/routes/banking_routes.dart';
import '../models/taxes.dart';

abstract class GetPaidMontlyTaxesUseCaseProtocol {
  Future<List<BankingTaxes>> execute();
}

class GetPaidMontlyTaxesUseCase extends GetPaidMontlyTaxesUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetPaidMontlyTaxesUseCase({required this.routes});

  @override
  Future<List<BankingTaxes>> execute() async {  
    final List<dynamic> response = await routes.getPaidTaxesMontly();
    return response.map((item) => BankingTaxes.fromMap(item)).toList();
  }
}
