import 'package:caveo/features/invoice/domain/value-object/invoice_issue_date.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('InvoiceIssueDateValueObject', () {
    test('should create value object for today\'s date', () {
      final now = DateTime.now();
      final issueDate = InvoiceExpectedDateValueObject.create(now);
      expect(issueDate, isA<InvoiceExpectedDateValueObject>());
      expect(issueDate.issueDate, equals(now));
    });

    test('should create value object for future date', () {
      final futureDate = DateTime.now().add(const Duration(days: 1));
      final issueDate = InvoiceExpectedDateValueObject.create(futureDate);
      expect(issueDate, isA<InvoiceExpectedDateValueObject>());
      expect(issueDate.issueDate, equals(futureDate));
    });

    test('should throw ArgumentError for past date', () {
      final yesterday = DateTime.now().subtract(const Duration(days: 1));
      expect(
        () => InvoiceExpectedDateValueObject.create(yesterday),
        throwsA(isA<ArgumentError>().having((e) => e.message, 'message',
            equals('Data de emissão deve ser hoje ou uma data futura'))),
      );
    });
  });
}
