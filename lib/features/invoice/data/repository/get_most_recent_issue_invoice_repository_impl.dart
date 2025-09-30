import 'package:result_dart/result_dart.dart';
import '../../ui/model/invoice_list_item.dart';
import '../mappers/invoice_mapper.dart';
import '../services/invoice_gateway.dart';
import 'get_most_recent_issue_invoice_repository.dart';

class GetMostRecentIssueInvoiceRepositoryImpl
    implements GetMostRecentIssueInvoiceRepository {
  final InvoiceGateway _invoiceGateway;

  GetMostRecentIssueInvoiceRepositoryImpl({
    required InvoiceGateway gateway,
  }) : _invoiceGateway = gateway;

  @override
  AsyncResult<InvoiceListItem> execute(String documentNumber) async {
    final input = IssueInvoiceGatewayInput(documentNumber: documentNumber);
    final response = await _invoiceGateway.getMostRecentIssueInvoice(input);

    if (response.isError()) {
      return Failure(
        response.exceptionOrNull() ?? Exception('Erro ao emitir fatura:'),
      );
    }

    final invoice = response.getOrNull();

    if (invoice == null) {
      return Failure(
        Exception('Ocorreu um erro ao buscar os detalhes da nota fiscal.'),
      );
    }

    return Success(invoice.toListItem());
  }
}
