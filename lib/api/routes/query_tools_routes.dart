import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class QueryToolsRoutesProtocol {
  void getAddress(
      {required String zipCode, Success? success, Failure? failure});
  void getStates({Success? success, Failure? failure});
  void getCity(
      {required String city,
      required String uf,
      Success? success,
      Failure? failure});
  void getCompanyData(
      {required String cnpj, Success? success, Failure? failure});
  void getCityById(
      {required String cityId, Success? success, Failure? failure});
}

class QueryToolsRoutes extends QueryToolsRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getAddress(
      {required String zipCode, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      path: '/ferramentas/consultar-cep/$zipCode',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getCompanyData(
      {required String cnpj, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      path: '/ferramentas/consultar-cnpj/$cnpj',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getStates({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      path: '/estados',
      queryParameters: {'search': ''},
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getCity(
      {required String city,
      required String uf,
      Success? success,
      Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      path: '/cidades/uf/$uf',
      queryParameters: {'search': city},
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getCityById(
      {required String cityId, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      path: '/cidades/$cityId',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
