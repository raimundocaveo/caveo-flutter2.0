import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class PaymentRoutesProtocol {
  void getOverdueStatements({Success? success, Failure? failure});
}

class PaymentRoutes extends PaymentRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getOverdueStatements({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      path: '/pagamentos/inadimplencia',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
