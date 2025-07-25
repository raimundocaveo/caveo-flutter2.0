import 'package:result_dart/result_dart.dart';
import '../../domain/entities/invoice.dart';
import 'issue_invoice_repository.dart';

abstract class IssueInvoiceRepositoryDecorator
    implements IssueInvoiceRepository {
  final IssueInvoiceRepository _repository;

  IssueInvoiceRepositoryDecorator(this._repository);

  @override
  AsyncResult<IssueInvoiceRepositoryOutput> execute(InvoiceEntity invoice) {
    return _repository.execute(invoice);
  }
}
