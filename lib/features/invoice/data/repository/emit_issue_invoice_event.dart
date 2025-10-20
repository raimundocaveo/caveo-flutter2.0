import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/event_analytics/event_analytics.dart';
import '../../ui/model/invoice_list_item.dart';
import 'get_most_recent_issue_invoice_repository.dart';
import 'issue_invoice_decorator.dart';

class EmitIssueInvoiceEventDecorator extends IssueInvoiceRepositoryDecorator {
  final EventAnalytics _eventAnalytics;

  EmitIssueInvoiceEventDecorator({
    required GetMostRecentIssueInvoiceRepository repository,
    required EventAnalytics eventAnalytics,
  })  : _eventAnalytics = eventAnalytics,
        super(repository);

  @override
  AsyncResult<InvoiceListItem> execute(String enterpriseId) async {
    final response = await super.execute(enterpriseId);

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
        'invoice_id': response.getOrNull()?.id,
        'enterprise_id': enterpriseId,
      },
    );

    return response;
  }
}
