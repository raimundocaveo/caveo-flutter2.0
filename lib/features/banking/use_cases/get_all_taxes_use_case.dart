

import 'dart:async';

import '../../../api/routes/banking_routes.dart';
import '../models/taxes.dart';

abstract class GetAllTaxesUseCaseProtocol {
  Future<List<BankingTaxes>> execute();
  Future<List<BankingTaxes>> executeYearly({ required String year, required String month, required String status });
}

class GetAllTaxesUseCase extends GetAllTaxesUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetAllTaxesUseCase({required this.routes});

  @override
  Future<List<BankingTaxes>> execute() async {
    final response = await routes.getTaxes();

    final List<dynamic> data = response['data'];

    return data.map((item) => BankingTaxes.fromMap(item)).toList();
  }
  
  @override
  Future<List<BankingTaxes>> executeYearly({ required String year, required String month, required String status }) async {
    final response = await routes.getTaxesYearly(year: year, month: month, status: status);

    final List<dynamic> data = response['data'];

    return data.map((item) => BankingTaxes.fromMap(item)).toList();
  }
}
