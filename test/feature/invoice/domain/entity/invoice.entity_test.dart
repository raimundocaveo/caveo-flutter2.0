import 'package:caveo/core/domain/entities/user_profile.dart';
import 'package:caveo/features/business_payers/domain/business_payer_entity.dart';
import 'package:caveo/features/invoice/domain/entities/invoice.dart';
import 'package:caveo/features/invoice/domain/entities/payer.dart';
import 'package:caveo/features/invoice/domain/entities/service_city.dart';
import 'package:caveo/features/invoice/domain/value-object/invoice_amout.dart';
import 'package:caveo/features/invoice/domain/value-object/invoice_description.dart';
import 'package:caveo/features/invoice/domain/value-object/invoice_issue_date.dart';
import 'package:caveo/shared/models/empresa_model.dart';
import 'package:faker/faker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helper/faker_enterprise_document_number.dart';

final faker = Faker();

class FakeEnterprise extends Mock implements Empresa {}

class FakeUserProfile extends Mock implements UserProfile {
  @override
  List<Empresa> get enterprises => [FakeEnterprise()];
}

void main() {
  group('invoice.entity', () {
    late FakeUserProfile userProfile;

    setUp(() {
      userProfile = FakeUserProfile();
    });

    test('Should create a valid invoice entity', () {
      final invoice = InvoiceEntity.create(
        id: faker.guid.guid(),
        payer: PayerEntity.createBusinessPayer(
          businessPayer: BusinessPayerEntity.create(
            id: faker.guid.guid(),
            name: faker.company.name(),
            documentNumber: FakerEnterpriseDocumentNumber.generate(),
            email: faker.internet.email(),
          ),
        ),
        amount: faker.randomGenerator.decimal(min: 1.0),
        description: faker.lorem.sentence(),
        expectedDate: DateTime.now(),
        status: 'pending',
        previewReceivedAt: DateTime.now(),
        serviceCity: InvoiceServiceCityEntity(
          city: 'SP',
          uf: 'São Paulo',
        ),
      );

      expect(invoice, isA<InvoiceEntity>());
      expect(invoice.expectedDate.value, isA<DateTime>());
      expect(invoice.payer, isA<PayerEntity>());
      expect(invoice.serviceCity, isA<InvoiceServiceCityEntity>());
      expect(invoice.status, 'pending');
    });

    test('Should not create with an invalid amount', () {
      expect(
        () => InvoiceEntity.create(
          id: faker.guid.guid(),
          previewReceivedAt: DateTime.now(),
          payer: PayerEntity.createBusinessPayer(
            businessPayer: BusinessPayerEntity.create(
              id: '',
              name: faker.company.name(),
              documentNumber: '10192012',
              email: faker.internet.email(),
            ),
          ),
          amount: 0.9,
          description: faker.lorem.sentence(),
          expectedDate: DateTime.now(),
          status: 'pending',
          serviceCity: InvoiceServiceCityEntity(
            city: 'SP',
            uf: 'São Paulo',
          ),
        ),
        throwsA(isA<ArgumentError>()),
      );
    });

    test(
      'Should create an empty invoice entity and validate it as invalid and returns a validation error',
      () {
        final invoice = InvoiceEntity.empty(userProfile);
        final result = invoice.copyWith(
          id: faker.guid.guid(),
          payer: PayerEntity.createBusinessPayer(
            businessPayer: BusinessPayerEntity.create(
              id: faker.guid.guid(),
              name: faker.company.name(),
              documentNumber: FakerEnterpriseDocumentNumber.generate(),
              email: faker.internet.email(),
            ),
          ),
          amount: InvoiceAmountValueObject.empty(),
          description: InvoiceDescriptionValueObject.empty(),
          expectedDate: InvoiceExpectedDateValueObject.empty(),
          previewReceivedAt: DateTime.now(),
          status: 'pending',
          serviceCity: InvoiceServiceCityEntity(
            city: 'SP',
            uf: 'São Paulo',
          ),
        );

        final validationResult = result.validate();

        expect(validationResult.isSuccess(), false);
        expect(
          validationResult.exceptionOrNull().toString(),
          contains('Valor da nota fiscal deve ser maior que zero'),
        );
      },
    );

    test('Should create a invoice with preview receive at', () {
      final previewDate = DateTime.now().add(const Duration(days: 10));
      final invoice = InvoiceEntity.create(
        id: faker.guid.guid(),
        payer: PayerEntity.createBusinessPayer(
          businessPayer: BusinessPayerEntity.create(
            id: faker.guid.guid(),
            name: faker.company.name(),
            documentNumber: FakerEnterpriseDocumentNumber.generate(),
            email: faker.internet.email(),
          ),
        ),
        amount: faker.randomGenerator.decimal(min: 1.0),
        description: faker.lorem.sentence(),
        expectedDate: previewDate,
        status: 'pending',
        serviceCity: InvoiceServiceCityEntity(
          city: 'SP',
          uf: 'São Paulo',
        ),
        previewReceivedAt: previewDate,
      );

      expect(invoice, isA<InvoiceEntity>());
      expect(invoice.previewReceivedAt, previewDate);
    });
  });
}
