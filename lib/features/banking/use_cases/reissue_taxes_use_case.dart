import '../../../api/routes/banking_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class ReissueTaxesUseCaseProtocol {
  void execute({List<int>? taxesIds});
}

class ReissueTaxesUseCase extends ReissueTaxesUseCaseProtocol {
  final BankingRoutesProtocol routes;

  ReissueTaxesUseCase({required this.routes});

  @override
  Future<void> execute({List<int>? taxesIds}) async {
    return await routes.reissueTaxes(taxesIds: taxesIds);
  }
}
