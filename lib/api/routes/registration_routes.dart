import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class RegistrationRoutesProtocol {
  void getStep({Success? success, Failure? failure});
}

class RegistrationRoutes extends RegistrationRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getStep({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v2',
      path: '/auth/abertura-empresa',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
