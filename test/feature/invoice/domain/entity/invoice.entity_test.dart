import 'package:caveo/features/invoice/domain/entities/invoice.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('invoice.entity', () {
    test('Should create a valid invoice entity', () {
      final invoice = InvoiceEntity.create(
        enterpriseId: 'client123',
        serviceInvoiceId: 'service123',
        amount: 150.0,
        description: 'Consulting services',
        issueDate: DateTime.now(),
      );

      expect(invoice, isA<InvoiceEntity>());
    });

    test('Should throw error for invoice.entity with negative amount', () {
      expect(
        () => InvoiceEntity.create(
          enterpriseId: 'client123',
          serviceInvoiceId: 'service123',
          amount: -150.0,
          description: 'Consulting services',
          issueDate: DateTime.now(),
        ),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('Should throw error for invoice.entity with empty description', () {
      expect(
        () => InvoiceEntity.create(
          enterpriseId: 'client123',
          serviceInvoiceId: 'service123',
          amount: 150.0,
          description: '',
          issueDate: DateTime.now(),
        ),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('Should throw error for invoice.entity with past issue date', () {
      expect(
        () => InvoiceEntity.create(
          enterpriseId: 'client123',
          serviceInvoiceId: 'service123',
          amount: 150.0,
          description: 'Consulting services',
          issueDate: DateTime.now().subtract(const Duration(days: 1)),
        ),
        throwsA(isA<ArgumentError>()),
      );
    });
  });
}
