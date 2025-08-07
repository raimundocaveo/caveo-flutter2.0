import 'package:caveo/features/business_payers/domain/business_payer_entity.dart';
import 'package:caveo/features/invoice/domain/entities/invoice.dart';
import 'package:faker/faker.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helper/faker_enterprise_document_number.dart';

final faker = Faker();
void main() {
  group('invoice.entity', () {
    test('Should create a valid invoice entity', () {
      final invoice = InvoiceEntity.create(
        payer: BusinessPayerEntity.create(
          id: faker.guid.guid(),
          name: faker.person.name(),
          documentNumber: FakerEnterpriseDocumentNumber.generate(),
        ),
        id: faker.guid.guid(),
        status: 'pending',
        amount: faker.randomGenerator.decimal(min: 1.0),
        description: faker.lorem.sentence(),
        issueDate: DateTime.now(),
      );

      expect(invoice, isA<InvoiceEntity>());
    });

    test('Should throw error for invoice.entity with negative amount', () {
      expect(
        () => InvoiceEntity.create(
          payer: BusinessPayerEntity.create(
              id: 'id', name: 'name', documentNumber: 'documentNumber'),
          id: 'invoice123',
          status: 'pending',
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
          id: 'invoice123',
          status: 'pending',
          payer: BusinessPayerEntity.create(
              id: 'id', name: 'name', documentNumber: 'documentNumber'),
          amount: 150.0,
          description: '',
          issueDate: DateTime.now(),
        ),
        throwsA(isA<ArgumentError>()),
      );
    });
  });
}
