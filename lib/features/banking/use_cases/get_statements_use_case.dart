import 'dart:async';

import '../../../api/routes/banking_routes.dart';
import '../models/statements.dart';

abstract class GetStatementsUseCaseProtocol {
  FutureOr<List<Statement>> execute();
}

class GetStatementsUseCase extends GetStatementsUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetStatementsUseCase({required this.routes});

  @override
  FutureOr<List<Statement>> execute() async {
    final response = await routes.getStatements();
    
    final data = response['data'] as List<dynamic>;

    return data.map((item) => Statement.fromMap(item)).toList();
  }
}
