import 'package:caveo/core/data/api_pagination_metadata.dart';
import 'package:caveo/features/invoice/data/repository/get_invoice_list_repository_impl.dart';
import 'package:caveo/features/invoice/data/services/invoice_gateway.dart';
import 'package:caveo/features/invoice/model/invoice_api_list_model.dart';
import 'package:caveo/features/invoice/model/invoice_api_model.dart';
import 'package:caveo/features/invoice/ui/model/invoice_list_item.dart';
import 'package:faker/faker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

import '../../../helper/faker_enterprise_document_number.dart';
import '../../../helper/faker_tax_id.dart';

class MockInvoiceGateway extends Mock implements InvoiceGateway {}

final faker = Faker();

void main() {
  group('getInvoicesRepository', () {
    late MockInvoiceGateway gateway;

    setUp(() {
      gateway = MockInvoiceGateway();

      registerFallbackValue(
        GetInvoiceListInput(
          page: 1,
          pageSize: 1,
          documentNumber: FakerEnterpriseDocumentNumber.generate(),
          date: DateTime.now(),
        ),
      );
    });

    test('Should return a invoice list', () async {
      final response = InvoiceApiListModel(
        invoices: List.generate(
          1,
          (index) => InvoiceApiModel(
            id: faker.randomGenerator.integer(100),
            total: faker.randomGenerator.decimal(min: 1.0),
            expectedDate: DateTime.now().toString(),
            payer: PayerApiModel.fromJson(
              {
                'id': faker.randomGenerator.integer(100),
                'name': faker.person.name(),
                'documentNumber': FakerTaxId.generate(),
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
          ),
        ),
        metadata: Metadata(currentPage: 1, totalPages: 1, totalData: 1),
      );

      when(() => gateway.getInvoices(any())).thenAnswer(
        (_) async => Success(response),
      );

      final repository = GetInvoiceListImpl(
        gateway: gateway,
      );

      final result = await repository.execute(
        page: 1,
        pageSize: 20,
        documentNumber: FakerEnterpriseDocumentNumber.generate(),
        date: DateTime.now(),
      );

      expect(result, isA<Success>());
      expect(result, isA<Success<List<InvoiceListItem>, Object>>());
    });
  });
}
