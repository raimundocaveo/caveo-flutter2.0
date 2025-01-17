import '../../../api/routes/banking_routes.dart';
import '../../../models/server_error.dart';
import '../../../models/tax.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(Tax tax);

abstract class GetTaxesByIdUseCaseProtocol {
  Future<Tax> execute(String taxId);
}

class GetTaxesByIdUseCase extends GetTaxesByIdUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetTaxesByIdUseCase({required this.routes});

  @override
  Future<Tax> execute(String taxId) async {
    final response = await routes.getTaxesById(id: taxId);
    return Tax.fromMap(response);
  }
}
