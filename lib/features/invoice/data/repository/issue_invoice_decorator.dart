import 'package:result_dart/result_dart.dart';
import '../../domain/entities/invoice.dart';
import 'get_most_recent_issue_invoice_repository.dart';

abstract class IssueInvoiceRepositoryDecorator
    implements GetMostRecentIssueInvoiceRepository {
  final GetMostRecentIssueInvoiceRepository _repository;

  IssueInvoiceRepositoryDecorator(this._repository);

  @override
  AsyncResult<InvoiceEntity> execute(String enterpriseId) {
    return _repository.execute(enterpriseId);
  }
}
