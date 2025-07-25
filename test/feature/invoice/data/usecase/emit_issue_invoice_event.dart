import 'package:result_dart/result_dart.dart';

import 'issue_invoice_decorator.dart';

class EmitIssueInvoiceEventDecorator extends IssueInvoiceDecorator {
  EmitIssueInvoiceEventDecorator(super.usecase);

  @override
  AsyncResult<Unit> execute() {
    // Emit the event "ISSUED_INVOICE" here
    print('Event: ISSUED_INVOICE emitted');

    // Call the original use case execution
    return super.execute();
  }
}
