import 'package:caveo/features/invoice/domain/value-object/invoice_amout.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('InvoiceAmountValueObject', () {
    test('should create InvoiceAmountValueObject with valid amount', () {
      final amount = InvoiceAmountValueObject.create(100.0);
      expect(amount, isA<InvoiceAmountValueObject>());
      expect(amount.value, 100.0);
    });

    test('should create InvoiceAmountValueObject with 1.00 amount', () {
      final amount = InvoiceAmountValueObject.create(1.00);
      expect(amount, isA<InvoiceAmountValueObject>());
      expect(amount.value, 1.00);
    });

    test('should throw ArgumentError when amount is negative', () {
      expect(
        () => InvoiceAmountValueObject.create(-50.0),
        throwsA(isA<ArgumentError>().having((e) => e.message, 'message',
            equals('Valor da nota fiscal deve ser maior que zero.'))),
      );
    });

    test('should not create InvoiceAmountValueObject with zero amount', () {
      expect(
        () => InvoiceAmountValueObject.create(0.0),
        throwsA(isA<ArgumentError>().having((e) => e.message, 'message',
            equals('Valor da nota fiscal deve ser maior que zero.'))),
      );
    });
  });
}
