import 'dart:async';

import '../../../api/routes/banking_routes.dart';
import '../models/taxes.dart';

abstract class GetPaidYearlyTaxesUseCaseProtocol {
  Future<List<BankingTaxes>> execute({ required String paymentDate });
}

class GetPaidYearlyTaxesUseCase extends GetPaidYearlyTaxesUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetPaidYearlyTaxesUseCase({required this.routes});

  @override
  Future<List<BankingTaxes>> execute({ required String paymentDate }) async {  
    final List<dynamic> response = await routes.getPaidYearlyTaxes(paymentDate: paymentDate);
    return response.map((item) => BankingTaxes.fromMap(item)).toList();
  }
}
