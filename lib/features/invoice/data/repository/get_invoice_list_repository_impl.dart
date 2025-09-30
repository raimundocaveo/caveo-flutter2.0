import 'package:result_dart/result_dart.dart';
import '../../ui/model/invoice_list_item.dart';
import '../mappers/invoice_mapper.dart';
import '../services/invoice_gateway.dart';
import 'get_invoice_list_repository.dart';

class GetInvoiceListImpl implements GetInvoiceListRepository {
  final InvoiceGateway _invoiceGateway;

  GetInvoiceListImpl({
    required InvoiceGateway gateway,
  }) : _invoiceGateway = gateway;

  @override
  AsyncResult<List<InvoiceListItem>> execute({
    required int page,
    required int pageSize,
    required String documentNumber,
    required DateTime date,
  }) async {
    final response = await _invoiceGateway.getInvoices(
      GetInvoiceListInput(
        page: page,
        pageSize: pageSize,
        documentNumber: documentNumber,
        date: date,
      ),
    );

    final result = response.fold<List<InvoiceListItem>>(
      (success) => success.invoices
          .map(
            (invoice) => invoice.toListItem(),
          )
          .toList(),
      (failure) => [],
    );

    return Success(result);
  }
}
