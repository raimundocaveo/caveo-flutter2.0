import '../../models/tax.dart';
import '../../support/extensions/general_extensions.dart';
import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class PaymentRoutesProtocol {
  void getOverdueTaxes({Success? success, Failure? failure});
  void getTaxesByStatus(
      {Success? success, Failure? failure, TaxStatus? status});
}

class PaymentRoutes extends PaymentRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getOverdueTaxes({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v4',
      path: '/taxas/inadimplencia',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getTaxesByStatus(
      {Success? success, Failure? failure, TaxStatus? status}) {
    final endpoint = Endpoint(
        version: 'v4',
        path: '/taxas/status',
        method: Method.get,
        queryParameters: {
          'status': status.isNotNull() ? getStatusText(status) : null
        });

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
