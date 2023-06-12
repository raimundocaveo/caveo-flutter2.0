import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class EnterpriseRoutesProtocol {
  void stopBilling({required String id, Success? success, Failure? failure});
}

class EnterpriseRoutes extends EnterpriseRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void stopBilling({required String id, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.put,
      version: 'v2',
      path: '/empresa/$id/pausar-faturamento',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
