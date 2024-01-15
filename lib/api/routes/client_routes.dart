import '../../models/client.dart';
import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class ClientRoutesProtocol {
  void getAllClients({Success? success, Failure? failure});
  void getAllHospitals({Success? success, Failure? failure});
  void deleteClient({required int id, Success? success, Failure? failure});
  void updateClient({Client? client, int? id, Success? success, Failure? failure});
  void createClient({required Client client, Success? success, Failure? failure});
}

class ClientRoutes extends ClientRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getAllClients({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/cliente',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void deleteClient({required int id, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.delete,
      version: 'v3',
      path: '/cliente/$id',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void updateClient({Client? client, int? id, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.put,
      data: client?.toMap(),
      version: 'v3',
      path: '/cliente/$id',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getAllHospitals({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/cliente/lista-pesquisa-pessoa-juridica',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void createClient({required Client client, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      path: '/cliente',
      method: Method.post,
      data: client.toMap(),
    );
    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
