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
      path: '/relatorio/mensal?year=$year&month=$month',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
