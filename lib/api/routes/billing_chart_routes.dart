import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class BillingChartRoutesProtocol {
  void getInvoicing({required String startDate, required String endDate, Success? success, Failure? failure});
  void getDuty({required String starDate, required String endDate, Success? success, Failure? failure});
}

class BillingChartRoutes extends BillingChartRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getInvoicing({required String startDate, required String endDate, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/fatura/grafico-mensal',
      queryParameters: {'startDate': startDate, 'endDate': endDate},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getDuty({required String starDate, required String endDate, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/fatura/grafico-faturamento',
      queryParameters: {'startDate': starDate, 'endDate': endDate},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
