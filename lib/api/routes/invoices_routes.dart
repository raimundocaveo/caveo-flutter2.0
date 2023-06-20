import 'package:flutter/material.dart';

import '../../features/invoice/models/monthly_invoice_range.dart';
import '../../shared/models/fatura_model.dart';
import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class InvoicesRoutesProtocol {
  void getAllInvoiceSeparatedByMonth({Success? success, Failure? failure});
  void getInvoices({
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
    MonthlyInvoiceRange? dateRange,
  });
  void getRecentInvoices({Success? success, Failure? failure});
  void createInvoice({required Fatura invoice, Success? success, Failure? failure});
  void deleteInvoice({required String id, Success? success, Failure? failure});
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
    MonthlyInvoiceRange? dateRange,
  }) {
    final endpoint = Endpoint(
      path: '/fatura',
      method: Method.get,
      version: 'v2',
      queryParameters: dateRange?.toMap(),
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
      version: 'v2',
      method: Method.get,
      path: '/fatura/faturas-recentes',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void createInvoice({required Fatura invoice, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v2',
      method: Method.post,
      path: '/fatura',
      data: invoice.toJson(),
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void deleteInvoice({required String id, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v2',
      method: Method.patch,
      path: '/fatura/cancelar/$id',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
