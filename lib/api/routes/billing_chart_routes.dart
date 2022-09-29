import 'package:flutter/foundation.dart';

import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class BillingChartRoutesProtocol {
  void getInvoicing({String month, String year, Success success, Failure failure});
}

class BillingChartRoutes extends BillingChartRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getInvoicing({@required String month, @required String year, Success success, Failure failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      path: '/fatura/grafico-mensal?month=$month&year=$year',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
