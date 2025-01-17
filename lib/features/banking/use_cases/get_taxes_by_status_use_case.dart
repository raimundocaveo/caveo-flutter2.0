

import 'dart:async';

import '../../../api/routes/banking_routes.dart';
import '../models/taxes.dart';

abstract class GetTaxesByStatusUseCaseProtocol {
  Future<List<BankingTaxes>> execute({required BankingTaxStatus status});
}

class GetTaxesByStatusUseCase extends GetTaxesByStatusUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetTaxesByStatusUseCase({required this.routes});

  @override
  Future<List<BankingTaxes>> execute({required BankingTaxStatus status}) async {
    final response = await routes.getTaxesByStatusAsync(status: status);
    
    final List<dynamic> data = response['data'];

    return data.map((item) => BankingTaxes.fromMap(item)).toList();
  }
}
