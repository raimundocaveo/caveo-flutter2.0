import 'package:caveo/features/invoice/application/usecase/issue_invoice.dart';
import 'package:result_dart/result_dart.dart';

abstract class IssueInvoiceDecorator implements IssueInvoiceUseCase {
  final IssueInvoiceUseCase _usecase;

  IssueInvoiceDecorator(this._usecase);

  @override
  AsyncResult<Unit> execute() {
    // Decorator logic can be added here
    return _usecase.execute();
  }
}
