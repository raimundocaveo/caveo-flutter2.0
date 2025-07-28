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
  AsyncResult<InvoiceEntity> execute(String enterpriseId) async {
    final input = IssueInvoiceGatewayInput(enterpriseId: '');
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

    return Success(
      InvoiceEntity.create(
        id: invoice.id.toString(),
        amount: invoice.total,
        description: invoice.description,
        enterpriseId: invoice.enterprise.id.toString(),
        status: invoice.status.status,
        issueDate: invoice.issueAt,
      ),
    );
  }
}
