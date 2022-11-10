import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class BillingChartRoutesProtocol {
  void getInvoicing({required String startDate, String? endDate, Success? success, Failure? failure});
  void getDuty({required String starDate, required String endDate, Success? success, Failure? failure});
}

class BillingChartRoutes extends BillingChartRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getInvoicing({required String startDate, String? endDate, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      path: '/fatura/grafico-mensal?startDate=$startDate&endDate=$endDate',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getDuty({required String starDate, required String endDate, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      path: '/fatura/grafico-faturamento?startDate=$starDate&endDate=$endDate',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getDuty({required String starDate, required String endDate, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      path: '/fatura/grafico-faturamento?startDate=$starDate&endDate=$endDate',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
