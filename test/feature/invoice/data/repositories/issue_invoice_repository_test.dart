import 'package:caveo/features/invoice/data/repository/get_most_recent_issue_invoice_repository.dart';
import 'package:caveo/features/invoice/data/repository/get_most_recent_issue_invoice_repository_impl.dart';
import 'package:caveo/features/invoice/data/services/invoice_gateway.dart';
import 'package:caveo/features/invoice/domain/entities/invoice.dart';
import 'package:caveo/features/invoice/model/invoice_api_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class MockInvoiceGateway extends Mock implements InvoiceGateway {}

// void main() {
//   group('IssueInvoiceRepository', () {
//     late MockInvoiceGateway gateway;

//     setUp(() {
//       gateway = MockInvoiceGateway();
//       registerFallbackValue(
//         IssueInvoiceGatewayInput(enterpriseId: ''),
//       );
//     });
//     test('Should create an invoice', () async {
//       when(() => gateway.getMostRecentIssueInvoice(any())).thenAnswer(
//         (_) async => Success(InvoiceApiModel(
//           enterprise: EnterpriseAccountApiModel(
//             id: 123,
//             name: 'Test Enterprise',
//             documentNumber: '123456789',
//           ),
//           id: 123,
//           description: 'Test Invoice',
//           status: InvoiceStatusApiModel.fromString('pending'),
//           issueAt: DateTime.now(),
//           total: 100.0,
//         )),
//       );

//       final repository = GetMostRecentIssueInvoiceRepositoryImpl(
//         gateway: gateway,
//       );

//       final invoice = InvoiceEntity.create(
//         enterpriseId: '123',
//         id: '1234',
//         status: 'pending',
//         amount: 1,
//         description: 'description',
//         issueDate: DateTime.now(),
//       );

//       final result = await repository.execute('123');

//       expect(result, isA<Success>());
//       expect(
//         result,
//         isA<Success<InvoiceEntity, Object>>().having(
//           (data) => data.getOrNull().id,
//           'invoiceId',
//           '123',
//         ),
//       );
//     });
//   });
// }
void main() {}
