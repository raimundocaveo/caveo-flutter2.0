import 'package:result_dart/result_dart.dart';
import '../../domain/entities/invoice.dart';
import '../services/invoice_gateway.dart';
import 'get_most_recent_issue_invoice_repository.dart';

class GetMostRecentIssueInvoiceRepositoryImpl
    implements GetMostRecentIssueInvoiceRepository {
  final InvoiceGateway _invoiceGateway;

  GetMostRecentIssueInvoiceRepositoryImpl({
    required InvoiceGateway gateway,
  }) : _invoiceGateway = gateway;

  @override
  AsyncResult<GetMostRecentIssueInvoiceRepositoryOutput> execute(
      InvoiceEntity invoice) async {
    final input = IssueInvoiceGatewayInput(
        enterpriseId: invoice.enterpriseId, amount: invoice.amount.value);
    final response = await _invoiceGateway.getMostRecentIssueInvoice(input);

    if (response.isError()) {
      return Failure(
        response.exceptionOrNull() ?? Exception('Erro ao emitir fatura:'),
      );
    }

    final invoiceId = response.getOrNull()?.invoiceId;

    if (invoiceId == null) {
      return Failure(
        Exception('Ocorreu um erro ao buscar os detalhes da nota fiscal.'),
      );
    }

    return Success(
        GetMostRecentIssueInvoiceRepositoryOutput(invoiceId: invoiceId));
  }
}
