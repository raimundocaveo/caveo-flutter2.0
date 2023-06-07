import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class SubscriptionVerifyRoutesProtocol {
  void getSubscription({Success? success, Failure? failure});
  void getInformation({Success? success, Failure? failure});
}

class SubscriptionVerifyRoutes extends SubscriptionVerifyRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getSubscription({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v2',
      path: '/auth/verificar-assinatura',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getInformation({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v2',
      path: '/app-informacoes',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
