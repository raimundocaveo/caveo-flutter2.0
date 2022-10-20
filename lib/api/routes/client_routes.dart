import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class ClientRoutesProtocol {
  void getAllClients({Success? success, Failure? failure});
}

class ClientRoutes extends ClientRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getAllClients({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      path: '/servico/clientes',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
