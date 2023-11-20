import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class SignatureRoutesProtocol {
  void getStripeLink({Success? success, Failure? failure});
  void getRenewalLink({Success? success, Failure? failure});
}

class SignatureRoutes extends SignatureRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getStripeLink({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/assinatura/gerenciar',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getRenewalLink({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/assinatura/subscription-renewal',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
