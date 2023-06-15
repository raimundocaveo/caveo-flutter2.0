import 'package:flutter/material.dart';

import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class InvoicesRoutesProtocol {
  void getAllInvoiceSeparatedByMonth({Success? success, Failure? failure});
  void getInvoices({
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
    String? starDate,
    String? endDate,
  });
  void getRecentInvoices({Success? success, Failure? failure});
}

class InvoicesRoutes extends InvoicesRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getAllInvoiceSeparatedByMonth({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v2',
      path: '/fatura/por-mes',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getInvoices({
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
    String? starDate,
    String? endDate,
  }) {
    final endpoint = Endpoint(
      path: '/fatura',
      method: Method.get,
      version: 'v2',
      queryParameters: {
        'data_emissao_before': starDate,
        'data_emissao_after': endDate,
      },
    );

    _provider.request(
      endpoint: endpoint,
      success: success,
      failure: failure,
      onComplete: onComplete,
    );
  }

  @override
  void getRecentInvoices({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v2',
      path: '/fatura/faturas-recentes',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
