import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class GraphicRoutesProtocol {
  void getInvoicing({String month, String year, Success success, Failure failure});
}

class GraphicRoutes extends GraphicRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getInvoicing({String month, String year, Success success, Failure failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      path: '/fatura/grafico-mensal?month=$month&year=$year',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
