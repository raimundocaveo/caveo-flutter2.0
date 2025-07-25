import 'package:caveo/features/invoice/domain/value-object/invoice_amout.dart';
import 'package:caveo/features/invoice/domain/value-object/invoice_description.dart';
import 'package:caveo/features/invoice/domain/value-object/invoice_issue_date.dart';
import 'package:flutter_test/flutter_test.dart';

class InvoiceEntity {
  String clientId;
  String serviceInvoiceId;
  String? serviceRenderedId;
  InvoiceAmountValueObject amount;
  InvoiceDescriptionValueObject description;
  InvoiceIssueDateValueObject issueDate;

  InvoiceEntity._({
    required this.clientId,
    required this.serviceInvoiceId,
    this.serviceRenderedId,
    required this.amount,
    required this.description,
    required this.issueDate,
  });

  factory InvoiceEntity.create({
    required String clientId,
    required String serviceInvoiceId,
    required double amount,
    required String description,
    required DateTime issueDate,
    String? serviceRenderedId,
  }) {
    return InvoiceEntity._(
      clientId: clientId,
      serviceInvoiceId: serviceInvoiceId,
      serviceRenderedId: serviceRenderedId,
      amount: InvoiceAmountValueObject.create(amount),
      description: InvoiceDescriptionValueObject.create(description),
      issueDate: InvoiceIssueDateValueObject.create(issueDate),
    );
  }
}

void main() {
  test('invoice.entity', () {
    final invoice = InvoiceEntity.create(
      clientId: 'client123',
      serviceInvoiceId: 'service123',
      amount: 150.0,
      description: 'Consulting services',
      issueDate: DateTime.now(),
    );

    expect(invoice, isA<InvoiceEntity>());
  });

  test('invoice.entity with negative amount throws error', () {
    expect(
      () => InvoiceEntity.create(
        clientId: 'client123',
        serviceInvoiceId: 'service123',
        amount: -150.0,
        description: 'Consulting services',
        issueDate: DateTime.now(),
      ),
      throwsA(isA<ArgumentError>()),
    );
  });

  test('invoice.entity with empty description throws error', () {
    expect(
      () => InvoiceEntity.create(
        clientId: 'client123',
        serviceInvoiceId: 'service123',
        amount: 150.0,
        description: '',
        issueDate: DateTime.now(),
      ),
      throwsA(isA<ArgumentError>()),
    );
  });

  test('invoice.entity with past issue date throws error', () {
    expect(
      () => InvoiceEntity.create(
        clientId: 'client123',
        serviceInvoiceId: 'service123',
        amount: 150.0,
        description: 'Consulting services',
        issueDate: DateTime.now().subtract(const Duration(days: 1)),
      ),
      throwsA(isA<ArgumentError>()),
    );
  });
}
