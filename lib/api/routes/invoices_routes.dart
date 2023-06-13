import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class InvoicesRoutesProtocol {
  void getAllInvoiceSeparatedByMonth({Success? success, Failure? failure});
  void getRecentInvoices({Success? success, Failure? failure});
}

class InvoicesRoutes extends InvoicesRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getAllInvoiceSeparatedByMonth({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v2',
      path: '/fatura/por-mes',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getRecentInvoices({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v2',
      path: '/fatura/faturas-recentes',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
