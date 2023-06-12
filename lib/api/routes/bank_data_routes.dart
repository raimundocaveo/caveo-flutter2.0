import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class BankDataRoutesProtocol {
  void getBankData({Success? success, Failure? failure});
}

class BankDataRoutes extends BankDataRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getBankData({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v2',
      path: '/dados-bancarios/omie-cash',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
