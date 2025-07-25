import 'package:result_dart/result_dart.dart';
import '../../domain/entities/invoice.dart';
import '../repository/emit_issue_invoice_event.dart';
import '../repository/issue_invoice_repository.dart';
import 'issue_invoice.dart';

final class IssueInvoiceUseCaseImpl implements IssueInvoiceUseCase {
  final IssueInvoiceRepository _repository;

  IssueInvoiceUseCaseImpl({
    required IssueInvoiceRepository repository,
  }) : _repository = EmitIssueInvoiceEventDecorator(repository);

  @override
  AsyncResult<IssueInvoiceUseCaseOutput> execute(InvoiceEntity entity) async {
    final result = await _repository.execute(entity);

    if (result.isError()) {
      return Failure(
          result.exceptionOrNull() ?? Exception('Falha ao emitir nota fiscal'));
    }

    final invoiceId = result.getOrNull()?.invoiceId;

    if (invoiceId == null) {
      return Failure(Exception('Falha ao obter ID da fatura emitida'));
    }

    return Success(IssueInvoiceUseCaseOutput(invoiceId: invoiceId));
  }
}
