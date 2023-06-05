import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class QueryToolsRoutesProtocol {
  void getAddress({required String zipCode, Success? success, Failure? failure});
}

class QueryToolsRoutes extends QueryToolsRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getAddress({required String zipCode, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      path: '/v2/ferramentas/consultar-cep/$zipCode',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
