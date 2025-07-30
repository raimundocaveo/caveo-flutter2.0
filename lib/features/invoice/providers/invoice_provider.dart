import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../shared/services/event_analytics/event_analytics.dart';
import '../../../shared/services/v2/async_http_client.dart';
import '../data/repository/get_most_recent_issue_invoice_repository.dart';
import '../data/repository/get_most_recent_issue_invoice_repository_impl.dart';
import '../data/services/invoice_gateway.dart';
import '../data/services/invoice_gateway_impl.dart';
import '../data/usecase/get_invoice_list.dart';
import '../data/usecase/get_invoice_list_impl.dart';
import '../data/usecase/get_most_recent_issue_invoice.dart';
import '../data/usecase/get_most_recent_issue_invoice_impl.dart';
import '../ui/viewmodel/invoice_viewmodel.dart';

class InvoiceProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<InvoiceGateway>(
        create: (context) => InvoiceGatewayImpl(
          httpClient: AsyncHttpClient(type: HttpClientType.accountingService),
        ),
      ),
      Provider<GetMostRecentIssueInvoiceRepository>(
        create: (context) => GetMostRecentIssueInvoiceRepositoryImpl(
          gateway: context.read<InvoiceGateway>(),
        ),
      ),
      Provider<GetMostRecentIssueInvoiceUseCase>(
        create: (context) => GetMostIssueInvoiceUseCaseImpl(
          repository: context.read<GetMostRecentIssueInvoiceRepository>(),
          eventAnalytics: context.read<EventAnalytics>(),
        ),
      ),
      Provider<GetInvoiceList>(
        create: (context) => GetInvoiceListImpl(
          gateway: context.read<InvoiceGateway>(),
        ),
      ),
      ChangeNotifierProvider<InvoiceViewModel>(
        create: (context) => InvoiceViewModel(
          mostRecentIssueInvoiceUseCase:
              context.read<GetMostRecentIssueInvoiceUseCase>(),
          getInvoiceListUseCase: context.read<GetInvoiceList>(),
        ),
      ),
    ];
  }
}
