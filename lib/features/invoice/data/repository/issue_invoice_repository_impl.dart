import 'package:result_dart/result_dart.dart';
import '../../domain/entities/invoice.dart';
import '../services/invoice_gateway.dart';
import 'issue_invoice_repository.dart';

class IssueInvoiceRepositoryImpl implements IssueInvoiceRepository {
  final InvoiceGateway _invoiceGateway;

  IssueInvoiceRepositoryImpl({
    required InvoiceGateway gateway,
  }) : _invoiceGateway = gateway;

  @override
  AsyncResult<IssueInvoiceRepositoryOutput> execute(
      InvoiceEntity invoice) async {
    final input = IssueInvoiceGatewayInput(
        enterpriseId: invoice.enterpriseId, amount: invoice.amount.value);
    final response = await _invoiceGateway.issueInvoice(input);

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

    return Success(IssueInvoiceRepositoryOutput(invoiceId: invoiceId));
  }
}
