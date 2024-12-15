import 'dart:async';

import '../../../api/routes/banking_routes.dart';
import '../models/bank_info.dart';

abstract class GetBankAccountUseCaseProtocol {
  Future<BankInfo?> execute();
}

class GetBankAccountUseCase extends GetBankAccountUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetBankAccountUseCase({required this.routes});

  @override
  Future<BankInfo?> execute() async {
    final response = await routes.getBankDetails();
    return BankInfo.fromMap(response);
  }
}
