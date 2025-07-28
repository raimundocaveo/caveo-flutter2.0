import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/event_analytics/event_analytics.dart';
import '../../domain/entities/invoice.dart';
import 'issue_invoice_decorator.dart';
import 'get_most_recent_issue_invoice_repository.dart';

class EmitIssueInvoiceEventDecorator extends IssueInvoiceRepositoryDecorator {
  final EventAnalytics _eventAnalytics;

  EmitIssueInvoiceEventDecorator(
    GetMostRecentIssueInvoiceRepository repository, {
    required EventAnalytics eventAnalytics,
  })  : _eventAnalytics = eventAnalytics,
        super(repository);

  @override
  AsyncResult<GetMostRecentIssueInvoiceRepositoryOutput> execute(
      InvoiceEntity invoice) async {
    final response = await super.execute(invoice);

    if (response.isError()) {
      return response;
    }

    await _eventAnalytics.trackEvent(
      EventAnalytics.createEventName(
        eventName: CommonEventsAnalytics.finished.value,
        elementName: 'Fluxo emissão de Nota Fiscal',
        context: 'Emitir Nota Fiscal',
      ),
      parameters: {
        'invoice_id': response.getOrNull()?.invoiceId,
      },
    );

    return response;
  }
}
