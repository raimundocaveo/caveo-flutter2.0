import 'package:caveo/features/business_payers/domain/business_payer_entity.dart';
import 'package:caveo/features/invoice/domain/entities/payer.dart';
import 'package:caveo/features/natural_person_payers/domain/natural_person_payer_entity.dart';
import 'package:faker/faker.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helper/faker_enterprise_document_number.dart';
import '../../../helper/faker_tax_id.dart';

final faker = Faker();
void main() {
  group('PayerEntity', () {
    test('Should create a valid individual payer', () {
      final documentNumber = FakerEnterpriseDocumentNumber.generate();
      final payer = PayerEntity.createBusinessPayer(
        businessPayer: BusinessPayerEntity.create(
          id: faker.guid.guid(),
          name: faker.company.name(),
          documentNumber: documentNumber,
          email: faker.internet.email(),
        ),
      );

      expect(payer, isA<PayerEntity>());
      expect(
          payer.documentNumber, documentNumber.replaceAll(RegExp(r'\D'), ''));
    });

    test('Should not create an invalid business payer', () {
      expect(
        () => PayerEntity.createBusinessPayer(
          businessPayer: BusinessPayerEntity.create(
            id: '',
            name: faker.company.name(),
            documentNumber: '10192012',
            email: faker.internet.email(),
          ),
        ),
        throwsA(isA<ArgumentError>()),
      );
    });

    test(
      'Should create a natural payer',
      () => () {
        final documentNumber = FakerTaxId.generate();

        final payer = PayerEntity.createNaturalPersonPayer(
          naturalPerson: NaturalPersonPayerEntity.create(
            id: faker.guid.guid(),
            name: faker.person.name(),
            documentNumber: documentNumber,
            email: faker.internet.email(),
          ),
        );

        expect(payer, isA<PayerEntity>());
        expect(
          payer.documentNumber,
          documentNumber.replaceAll(RegExp(r'\D'), ''),
        );
      },
    );
  });

  test('Should create an empty payer', () {
    final payer = PayerEntity.empty();

    expect(payer, isA<PayerEntity>());
    expect(payer.id, '');
    expect(payer.name, '');
    expect(payer.email, '');
    expect(payer.documentNumber, '');
  });
}
