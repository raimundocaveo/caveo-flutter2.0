import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class ReportRoutesProtocol {
  void getMonthlyReport({required String month, required String year, Success? success, Failure? failure});
}

class ReportRoutes extends ReportRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getMonthlyReport({required String month, required String year, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v2',
      path: '/relatorio/mensal',
      queryParameters: {'month': month, 'year': year},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
