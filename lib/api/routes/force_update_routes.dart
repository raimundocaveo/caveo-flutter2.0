import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class ForceUpdateRoutesProtocol {
  void getMinimumVersion({Success? success, Failure? failure});
}

class ForceUpdateRoutes extends ForceUpdateRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getMinimumVersion({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/force-update',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
