import 'package:flutter/foundation.dart';
import 'package:result_dart/result_dart.dart';
import '../../domain/entities/invoice.dart';
import '../services/invoice_gateway.dart';
import 'get_invoice_list.dart';

class GetInvoiceListImpl implements GetInvoiceList {
  final InvoiceGateway _invoiceGateway;

  GetInvoiceListImpl({
    required InvoiceGateway gateway,
  }) : _invoiceGateway = gateway;

  @override
  AsyncResult<List<InvoiceEntity>> execute({
    required int page,
    required int pageSize,
  }) async {
    final response = await _invoiceGateway.getInvoices(
      GetInvoiceListInput(page: page, pageSize: pageSize),
    );

    debugPrint('Response: $response');

    final result = response.fold<List<InvoiceEntity>>(
      (success) => success.invoices
          .map(
            (invoice) => InvoiceEntity.create(
              id: invoice.id.toString(),
              amount: invoice.total,
              description: invoice.description,
              enterpriseId: invoice.enterprise.id.toString(),
              status: invoice.status.status,
              issueDate: invoice.issueAt,
            ),
          )
          .toList(),
      (failure) => [],
    );

    return Success(result);
  }
}
