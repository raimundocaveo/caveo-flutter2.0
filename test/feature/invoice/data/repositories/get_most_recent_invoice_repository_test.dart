import 'package:caveo/features/invoice/data/repository/get_most_recent_issue_invoice_repository_impl.dart';
import 'package:caveo/features/invoice/data/services/invoice_gateway.dart';
import 'package:caveo/features/invoice/model/invoice_api_model.dart';
import 'package:caveo/features/invoice/ui/model/invoice_list_item.dart';
import 'package:faker/faker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

import '../../../helper/faker_enterprise_document_number.dart';

class MockInvoiceGateway extends Mock implements InvoiceGateway {}

final faker = Faker();

void main() {
  group('getMostRecentInvoice', () {
    late MockInvoiceGateway gateway;

    setUp(() {
      gateway = MockInvoiceGateway();

      registerFallbackValue(
        IssueInvoiceGatewayInput(
          documentNumber: FakerEnterpriseDocumentNumber.generate(),
        ),
      );
    });

    test('Should return a invoice list', () async {
      final response = InvoiceApiModel(
        id: faker.randomGenerator.integer(100),
        total: faker.randomGenerator.decimal(min: 1.0),
        expectedDate: DateTime.now().toString(),
        payer: PayerApiModel.fromJson(
          {
            'id': faker.randomGenerator.integer(100),
            'name': faker.person.name(),
            'documentNumber': FakerEnterpriseDocumentNumber.generate(),
            'email': faker.internet.email(),
          },
        ),
        description: faker.lorem.sentence(),
        status: InvoiceStatusApiModel.fromJson({'status': 'pending'}),
        issueAt: DateTime.now().toString(),
        enterprise: EnterpriseAccountApiModel.fromJson(
          {
            'id': faker.randomGenerator.integer(100),
            'name': faker.company.name(),
            'documentNumber': FakerEnterpriseDocumentNumber.generate(),
          },
        ),
      );

      when(() => gateway.getMostRecentIssueInvoice(any())).thenAnswer(
        (_) async => Success(response),
      );

      final repository = GetMostRecentIssueInvoiceRepositoryImpl(
        gateway: gateway,
      );

      final enterpriseIdParams = FakerEnterpriseDocumentNumber.generate();

      final result = await repository.execute(enterpriseIdParams);

      expect(result, isA<Success>());
      expect(result, isA<Success<InvoiceListItem, Object>>());
    });
  });
}
