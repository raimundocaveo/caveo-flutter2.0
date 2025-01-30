import '../../../api/routes/banking_routes.dart';
import '../models/statament.dart';

abstract class GetStatementByTransactionKeyUseCaseProtocol {
  Future<dynamic> execute({required String transactionKey});
}

class GetStatementByTransactionKeyUseCase extends GetStatementByTransactionKeyUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetStatementByTransactionKeyUseCase({required this.routes});

  @override
  Future<dynamic> execute({required String transactionKey}) async {
    final response = await routes.getStatementByTransactionKey(transactionKey: transactionKey);
    return BaseTransaction.fromMap(response);
  }
}
