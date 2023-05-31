import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class ServicesRoutesProtocol {
  void getServicesByStatus({required String clientId, Success? success, Failure? failure});
}

class ServicesRoutes extends ServicesRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getServicesByStatus({required String clientId, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      path: '/servico/por-status?status=PREVISTO&status=NAO_FATURADO&clientId=$clientId&date=2023-05-31',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
