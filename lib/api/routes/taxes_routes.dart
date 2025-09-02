import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';

import '../setup/api_host.dart';
import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class TaxesRoutesProtocol {
  void getTaxesByYear(
      {required String year, Success? success, Failure? failure});
  // taxesIds
  void reissueTaxBillTicket(
      {List<int>? taxesIds, Success? success, Failure? failure});
  void updateTaxesStatus(
      {required List<int> taxesIds, Success? success, Failure? failure});
  void getTaxesByMonth(
      {required String year,
      required String month,
      Success? success,
      Failure? failure});
  void getTaxesById(
      {required String id,
      Success? success,
      Failure? failure,
      VoidCallback? onComplete});
  void putLetsBank({required String id, Success? success, Failure? failure});
  void codeVerification(
      {required String id,
      required String code,
      Success? success,
      Failure? failure});
  void getMonthClosure(
      {required String id, Success? success, Failure? failure});
  void payAllTaxes({required String id, Success? success, Failure? failure});
  void recalculateTaxes({Success? success, Failure? failure});
  void reissueAllTaxes({required Success success, Failure failure});
  Future<void> simulateTax({
    void Function(DioException)? failure,
    void Function(dynamic)? success,
    required double value,
    required String documentNumber,
  });
  Future<void> simulateTaxWithoutBilling({
    void Function(DioException)? failure,
    void Function(dynamic)? success,
    required double value,
    required String documentNumber,
  });
  Future<void> simulateTaxCalculator({
    void Function(DioException)? failure,
    void Function(dynamic)? success,
    required String documentNumber,
    required double value,
  });
}

class TaxesRoutes extends TaxesRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getTaxesByYear(
      {required String year, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/tributos/anual',
      queryParameters: {'year': year},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void reissueTaxBillTicket(
      {List<int>? taxesIds, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.post,
      version: 'v3',
      path: '/tributos/segunda-via',
      data: {'taxesIds': taxesIds},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  Future<void> simulateTax({
    void Function(DioException)? failure,
    void Function(dynamic)? success,
    required double value,
    required String documentNumber,
  }) async {
    final endpoint = Endpoint(
      method: Method.post,
      path:
          '${ApiHost.accountingBaseURL}/accounting/tax/$documentNumber/simulate',
      external: true,
      data: {
        'value': value,
      },
    );

    try {
      final response = await _provider.requestAsync(endpoint: endpoint);
      success?.call(response);
    } on DioException catch (e) {
      failure?.call(e);
    }
  }

  @override
  Future<void> simulateTaxCalculator({
    void Function(DioException)? failure,
    void Function(dynamic)? success,
    required String documentNumber,
    required double value,
  }) async {
    final endpoint = Endpoint(
      method: Method.post,
      path: '${ApiHost.accountingBaseURL}/accounting/tax/simulate',
      external: true,
      data: {
        'documentNumber': documentNumber,
        'value': value,
      },
    );

    try {
      final response = await _provider.requestAsync(endpoint: endpoint);
      success?.call(response);
    } on DioException catch (e) {
      failure?.call(e);
    }
  }

  @override
  Future<void> simulateTaxWithoutBilling({
    void Function(DioException)? failure,
    void Function(dynamic)? success,
    required double value,
    required String documentNumber,
  }) async {
    final endpoint = Endpoint(
      method: Method.post,
      path: '${ApiHost.accountingBaseURL}/general/transfer/simulate',
      external: true,
      data: {
        'documentNumber': documentNumber,
      },
    );

    try {
      final response = await _provider.requestAsync(endpoint: endpoint);
      success?.call(response);
    } on DioException catch (e) {
      failure?.call(e);
    }
  }

  @override
  void updateTaxesStatus(
      {required List<int> taxesIds, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.put,
      version: 'v3',
      path: '/tributos/atualizar-status',
      data: {'taxesIds': taxesIds},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getTaxesByMonth(
      {required String year,
      required String month,
      Success? success,
      Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/tributos/mensal',
      queryParameters: {'year': year, 'month': month},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getTaxesById(
      {required String id,
      Success? success,
      Failure? failure,
      VoidCallback? onComplete}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/tributos/$id',
    );

    _provider.request(
        endpoint: endpoint,
        success: success,
        failure: failure,
        onComplete: onComplete);
  }

  @override
  void putLetsBank({required String id, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.put,
      version: 'v3',
      path: '/tributos/pagar-letsbank/$id',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void codeVerification(
      {required String id,
      required String code,
      Success? success,
      Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.patch,
      version: 'v3',
      path: '/tributos/omie-sms-code/$id',
      data: {'omieSmsCode': code},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getMonthClosure(
      {required String id, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/tributos/fechamento-mes/$id',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void payAllTaxes({required String id, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.post,
      version: 'v3',
      path: '/tributos/fechamento-mes/pagar',
      data: {'enterpriseId': id},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void recalculateTaxes({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.post,
      version: 'v3',
      path: '/tributos/recalcular',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void reissueAllTaxes({required Success success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.post,
      version: 'v3',
      path: '/tributos/segunda-via',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
