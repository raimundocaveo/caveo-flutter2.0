import 'package:result_dart/result_dart.dart';

import '../../domain/entities/invoice.dart';
import 'issue_invoice_decorator.dart';
import 'issue_invoice_repository.dart';

class EmitIssueInvoiceEventDecorator extends IssueInvoiceRepositoryDecorator {
  EmitIssueInvoiceEventDecorator(super.repository);

  @override
  AsyncResult<IssueInvoiceRepositoryOutput> execute(
      InvoiceEntity invoice) async {
    final response = await super.execute(invoice);

    if (response.isError()) {
      return response;
    }

    print(
      'Emit issue invoice event for invoice ID: ${response.getOrNull()?.invoiceId}',
    );

    return response;
  }
}
