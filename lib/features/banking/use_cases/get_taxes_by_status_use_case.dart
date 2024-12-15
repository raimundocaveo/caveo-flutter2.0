

import 'dart:async';

import '../../../api/routes/banking_routes.dart';
import '../../../models/tax.dart';
import '../models/taxes.dart';

abstract class GetTaxesByStatusUseCaseProtocol {
  FutureOr<List<BankingTaxes>> execute({required TaxStatus status});
}

class GetTaxesByStatusUseCase extends GetTaxesByStatusUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetTaxesByStatusUseCase({required this.routes});

  @override
  FutureOr<List<BankingTaxes>> execute({required TaxStatus status}) async {
    final response = await routes.getTaxesByStatusAsync(status: status);
    
    final List<dynamic> data = response['data'];
    return data.map((item) => BankingTaxes.fromMap(item)).toList();
  }
}
