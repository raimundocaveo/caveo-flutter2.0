import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../models/tax.dart';
import '../../support/extensions/general_extensions.dart';
import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class BankingRoutesProtocol {
  void getPaymentSummary({Success? success, Failure? failure});
  void getProvisionedTaxesTotal(
      {Success? success, Failure? failure, VoidCallback? onComplete});
  void getCurrentMonthTaxes(
      {Success? success,
      Failure? failure,
      TaxStatus? status,
      VoidCallback? onComplete});
  void getStatements(
      {Success? success, Failure? failure, VoidCallback? onComplete});
  void getStatementById(
      {required String statementId,
      Success? success,
      Failure? failure,
      VoidCallback? onComplete});
  void getTaxesByStatus(
      {required TaxStatus status,
      Success? success,
      Failure? failure,
      VoidCallback? onComplete});
  FutureOr<num> getTaxesTotal();
  Future<Map<String, dynamic>> getTaxesByStatusAsync({required TaxStatus status});
  Future<Map<String, dynamic>> getBankDetails();
  FutureOr<num> getPaidPaymentsSummary();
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
  void getProvisionedTaxesTotal(
      {Success? success, Failure? failure, VoidCallback? onComplete}) {
    final endpoint = Endpoint(
      version: 'v4',
      path: '/banco/next-month-provisioned',
      method: Method.get,
    );

    _provider.request(
        endpoint: endpoint,
        success: success,
        failure: failure,
        onComplete: onComplete);
  }

  @override
  void getCurrentMonthTaxes(
      {Success? success,
      Failure? failure,
      TaxStatus? status,
      VoidCallback? onComplete}) {
    final endpoint = Endpoint(
        version: 'v4',
        path: '/taxas/status-mes',
        method: Method.get,
        queryParameters: {
          'status': status.isNotNull() ? getStatusText(status) : null
        });

    _provider.request(
        endpoint: endpoint,
        success: success,
        failure: failure,
        onComplete: onComplete);
  }

  @override
  void getStatements(
      {Success? success, Failure? failure, VoidCallback? onComplete}) {
    final endpoint = Endpoint(
        version: 'v4', path: '/banco/transactions', method: Method.get);

    _provider.request(
        endpoint: endpoint,
        success: success,
        failure: failure,
        onComplete: onComplete);
  }

  @override
  void getStatementById(
      {Success? success,
      Failure? failure,
      VoidCallback? onComplete,
      required String statementId}) {
    final endpoint = Endpoint(
        version: 'v4',
        path: '/banco/transactions/$statementId',
        method: Method.get,
        queryParameters: {'id': statementId});

    _provider.request(
        endpoint: endpoint,
        success: success,
        failure: failure,
        onComplete: onComplete);
  }

  @override
  void getTaxesByStatus(
      {required TaxStatus status,
      Success? success,
      Failure? failure,
      VoidCallback? onComplete}) {
    final endpoint = Endpoint(
        version: 'v4',
        path: '/taxas/status',
        method: Method.get,
        queryParameters: {
          'status': status.isNotNull() ? getStatusText(status) : null
        });

    _provider.request(
        endpoint: endpoint,
        success: success,
        failure: failure,
        onComplete: onComplete);
  }

  @override
  Future<Map<String, dynamic>> getBankDetails() async {
    final endpoint = Endpoint(
      version: 'v4',
      path: '/banco/details',
      method: Method.get,
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<Map<String, dynamic>> getTaxesByStatusAsync({ required TaxStatus status }) async {
    final endpoint = Endpoint(
      version: 'v4',
      path: '/taxas/status',
      method: Method.get,
      queryParameters: {
        'status': status.isNotNull() ? getStatusText(status) : null
      },
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  FutureOr<num> getTaxesTotal() async {
    final endpoint = Endpoint(
      version: 'v4',
      path: '/banco/current-month-taxes-total',
      method: Method.get,
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  FutureOr<num> getPaidPaymentsSummary() async {
    final endpoint = Endpoint(
      version: 'v4',
      path: '/banco/current-month-payments-summary',
      method: Method.get,
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }
}
