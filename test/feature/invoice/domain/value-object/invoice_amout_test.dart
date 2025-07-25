import 'package:caveo/features/invoice/domain/value-object/invoice_amout.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('InvoiceAmountValueObject', () {
    test('should create InvoiceAmountValueObject with valid amount', () {
      final amount = InvoiceAmountValueObject.create(100.0);
      expect(amount, isA<InvoiceAmountValueObject>());
      expect(amount.value, 100.0);
    });

    test('should throw ArgumentError when amount is negative', () {
      expect(
        () => InvoiceAmountValueObject.create(-50.0),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('should create InvoiceAmountValueObject with zero amount', () {
      final amount = InvoiceAmountValueObject.create(0.0);
      expect(amount, isA<InvoiceAmountValueObject>());
      expect(amount.value, 0.0);
    });
  });
}
