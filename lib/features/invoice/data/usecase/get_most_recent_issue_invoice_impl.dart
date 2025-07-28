import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/event_analytics/event_analytics.dart';
import '../../domain/entities/invoice.dart';
import '../repository/emit_issue_invoice_event.dart';
import '../repository/get_most_recent_issue_invoice_repository.dart';
import 'get_most_recent_issue_invoice.dart';

final class GetMostIssueInvoiceUseCaseImpl
    implements GetMostRecentIssueInvoiceUseCase {
  final GetMostRecentIssueInvoiceRepository _repository;

  GetMostIssueInvoiceUseCaseImpl({
    required GetMostRecentIssueInvoiceRepository repository,
    required EventAnalytics eventAnalytics,
  }) : _repository = EmitIssueInvoiceEventDecorator(
          repository,
          eventAnalytics: eventAnalytics,
        );

  @override
  AsyncResult<GetMostRecentIssueInvoiceUseCaseOutput> execute(
      InvoiceEntity entity) async {
    final result = await _repository.execute(entity);

    if (result.isError()) {
      return Failure(
          result.exceptionOrNull() ?? Exception('Falha ao emitir nota fiscal'));
    }

    final invoiceId = result.getOrNull()?.invoiceId;

    if (invoiceId == null) {
      return Failure(Exception('Falha ao obter ID da fatura emitida'));
    }

    return Success(
        GetMostRecentIssueInvoiceUseCaseOutput(invoiceId: invoiceId));
  }
}
