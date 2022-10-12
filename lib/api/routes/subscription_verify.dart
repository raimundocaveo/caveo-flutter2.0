import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class SubscriptionVerifyRoutesProtocol {
  void getSubscription({Success? success, Failure? failure});
}

class SubscriptionVerifyRoutes extends SubscriptionVerifyRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getSubscription({Success? success, Failure? failure}) {
    final endpoint = Endpoint(path: '/auth/verificar-assinatura', method: Method.get);

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
