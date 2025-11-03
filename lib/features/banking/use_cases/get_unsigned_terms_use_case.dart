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
    
    // Handle empty array or ensure response is a List
    if (response is List) {
      return Term.fromJsonList(response);
    } else if (response == null) {
      return [];
    } else {
      // If response is not a List, return empty list as fallback
      return [];
    }
  }
}
