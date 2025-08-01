import 'package:result_dart/result_dart.dart';
import '../../ui/model/invoice_list_item.dart';
import 'get_most_recent_issue_invoice_repository.dart';

abstract class IssueInvoiceRepositoryDecorator
    implements GetMostRecentIssueInvoiceRepository {
  final GetMostRecentIssueInvoiceRepository _repository;

  IssueInvoiceRepositoryDecorator(this._repository);

  @override
  AsyncResult<InvoiceListItem> execute(String enterpriseId) {
    return _repository.execute(enterpriseId);
  }
}
