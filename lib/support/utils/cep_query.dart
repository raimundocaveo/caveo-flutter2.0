import '../../api/routes/query_tools_routes.dart';
import '../../models/cep_query_model.dart';
import '../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(CepQueryModel address);

abstract class CepQueryProtocol {
  void getAddress({required String cepNumber, Success? success, Failure? failure});
}

class CepQuery extends CepQueryProtocol {
  @override
  void getAddress({required String cepNumber, Success? success, Failure? failure}) {
    final QueryToolsRoutesProtocol routes = QueryToolsRoutes();

    routes.getAddress(
      cepNumber: cepNumber,
      success: (result) {
        try {
          final address = CepQueryModel.fromMap(result);
          success?.call(address);
        } on Error catch (error) {
          failure?.call(error.asInternalError());
        }
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
