import 'package:result_dart/result_dart.dart';
import 'issue_invoice.dart';

final class IssueInvoiceUseCaseImpl implements IssueInvoiceUseCase {
  @override
  AsyncResult<Unit> execute() async {
    return const Success(unit);
  }
}
