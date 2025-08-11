import 'package:result_dart/result_dart.dart';
import '../../ui/model/invoice_list_item.dart';
import '../mappers/invoice_mapper.dart';
import '../services/get_invoice_gateway.dart';
import 'get_invoice_repository.dart';

class GetInvoiceRepositoryImpl implements GetInvoiceRepository {
  final GetInvoiceGateway _invoiceGateway;

  GetInvoiceRepositoryImpl({
    required GetInvoiceGateway gateway,
  }) : _invoiceGateway = gateway;

  @override
  AsyncResult<InvoiceListItem> getInvoiceById(String invoiceId) async {
    final response = await _invoiceGateway.getInvoice(invoiceId);

    if (response.isError()) {
      return Failure(
        response.exceptionOrNull() ?? Exception('Erro ao buscar nota fiscal'),
      );
    }

    final invoice = response.getOrNull();

    if (invoice == null) {
      return Failure(
        Exception('Nota fiscal não encontrada'),
      );
    }

    return Success(invoice.toListItem());
  }
}
