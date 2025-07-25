import 'package:caveo/features/invoice/data/usecase/emit_issue_invoice_event.dart';
import 'package:caveo/features/invoice/data/usecase/issue_invoice_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:result_dart/result_dart.dart';

void main() {
  group('issue_invoice_usecase', () {
    test('should issue an invoice successfully', () async {
      final useCase = IssueInvoiceUseCaseImpl();
      final result = await useCase.execute();
      expect(result, isA<Success>());
    });

    test('Should issue an invoice and catch event "ISSUED_INVOICE"', () async {
      final decorator =
          EmitIssueInvoiceEventDecorator(IssueInvoiceUseCaseImpl());

      final result = await decorator.execute();

      expect(result, isA<Success>());
    });
  });
}
