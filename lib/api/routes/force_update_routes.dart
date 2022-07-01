import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class ForceUpdateRoutesProtocol {
  void update({Success success, Failure failure});
}

class ForceUpdateRoutes extends ForceUpdateRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void update({Success success, Failure failure}) {
    final endpoint = Endpoint(path: '/force-update', method: Method.get);

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
