import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class InvoicesRoutesProtocol {
  void getInvoicesByMonth({Success? success, Failure? failure});
}

class InvoicesRoutes extends InvoicesRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getInvoicesByMonth({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      path: '/fatura/por-mes',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
