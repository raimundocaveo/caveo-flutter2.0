import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class ReportRoutesProtocol {
  void getMonthlyReport({required String month, required String year, Success? success, Failure? failure});
}

class ReportRoutes extends ReportRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getMonthlyReport({required String month, required String year, Success? success, Failure? failure}) {
    final queryParameters = {'month': month, 'year': year};
    final endpoint = Endpoint(
      method: Method.get,
      path: '/v2/relatorio/mensal',
      queryParameters: queryParameters,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
