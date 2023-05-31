import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class QueryToolsRoutesProtocol {
  void getZipCode({required String zipCode, Success? success, Failure? failure});
}

class QueryToolsRoutes extends QueryToolsRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getZipCode({required String zipCode, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      path: '/ferramentas/consultar-cep/$zipCode',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
