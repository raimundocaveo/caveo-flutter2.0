import 'dart:async';

import '../../../api/routes/banking_routes.dart';
import '../models/terms.dart';

abstract class GetUnsignedTermsUseCaseProtocol {
  Future<List<Term>> execute();
}

class GetUnsignedTermsUseCase extends GetUnsignedTermsUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetUnsignedTermsUseCase({required this.routes});

  @override
  Future<List<Term>> execute() async {
    final response = await routes.getUnsignedTerms();
    return Term.fromJsonList(response);
  }
}
