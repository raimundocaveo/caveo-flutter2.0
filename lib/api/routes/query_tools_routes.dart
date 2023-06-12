import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class QueryToolsRoutesProtocol {
  void getAddress({required String zipCode, Success? success, Failure? failure});
  void getCompanyData({required String cnpj, Success? success, Failure? failure});
}

class QueryToolsRoutes extends QueryToolsRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getAddress({required String zipCode, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v2',
      path: '/ferramentas/consultar-cep/$zipCode',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getCompanyData({required String cnpj, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v2',
      path: '/ferramentas/consultar-cnpj/$cnpj',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
