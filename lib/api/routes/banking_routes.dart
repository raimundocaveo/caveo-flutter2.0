import 'package:flutter/widgets.dart';

import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class BankingRoutesProtocol {
  void getPaymentSummary({Success? success, Failure? failure});
  void getPaidPaymentsSummary(
      {Success? success, Failure? failure, VoidCallback? onComplete});
  void getProvisionedTaxesTotal(
      {Success? success, Failure? failure, VoidCallback? onComplete});
}

class BankingRoutes extends BankingRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getPaymentSummary({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v4',
      path: '/banco/payment-summary',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getPaidPaymentsSummary(
      {Success? success, Failure? failure, VoidCallback? onComplete}) {
    final endpoint = Endpoint(
      version: 'v4',
      path: '/banco/current-month-payments-summary',
      method: Method.get,
    );

    _provider.request(
        endpoint: endpoint,
        success: success,
        failure: failure,
        onComplete: onComplete);
  }

  @override
  void getProvisionedTaxesTotal(
      {Success? success, Failure? failure, VoidCallback? onComplete}) {
    final endpoint = Endpoint(
      version: 'v4',
      path: '/banco/current-month-provisioned',
      method: Method.get,
    );

    _provider.request(
        endpoint: endpoint,
        success: success,
        failure: failure,
        onComplete: onComplete);
  }
}
