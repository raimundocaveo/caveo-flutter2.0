import 'package:flutter/material.dart';

import '../../models/date_range.dart';
import '../../models/invoice.dart';
import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class InvoicesRoutesProtocol {
  void getAllInvoiceSeparatedByMonth({Success? success, Failure? failure});
  void getInvoices({
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
    DateRange? dateRange,
  });
  void getRecentInvoices({Success? success, Failure? failure});
  void createInvoice(
      {required Invoice invoice, Success? success, Failure? failure});
  void deleteInvoice({required int id, Success? success, Failure? failure});
  void getProvisionedInvoiceTributes(
      {Success? success, Failure? failure, VoidCallback? onComplete});
  void resendEmail({required int id, Success? success, Failure? failure});
}

class InvoicesRoutes extends InvoicesRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getAllInvoiceSeparatedByMonth({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/fatura/por-mes',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getInvoices({
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
    DateRange? dateRange,
  }) {
    final endpoint = Endpoint(
      path: '/fatura',
      method: Method.get,
      version: 'v3',
      queryParameters: dateRange?.asInvoiceParams(),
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
      version: 'v3',
      method: Method.get,
      path: '/fatura/faturas-recentes',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void createInvoice(
      {required Invoice invoice, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      method: Method.post,
      path: '/fatura',
      data: invoice.toMap(),
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void deleteInvoice({required int id, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      method: Method.patch,
      path: '/fatura/cancelar/$id',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getProvisionedInvoiceTributes(
      {Success? success, Failure? failure, VoidCallback? onComplete}) {
    final endpoint = Endpoint(
      version: 'v4',
      method: Method.get,
      path: '/taxas/provisionado',
    );

    _provider.request(
        endpoint: endpoint,
        success: success,
        failure: failure,
        onComplete: onComplete);
  }

  @override
  void resendEmail({required int id, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      method: Method.post,
      path: '/fatura/reenviar/$id/',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
