import 'package:caveo/features/invoice/data/services/invoice_gateway.dart';
import 'package:caveo/features/invoice/data/usecase/get_invoice_list_impl.dart';
import 'package:caveo/features/invoice/domain/entities/invoice.dart';
import 'package:caveo/features/invoice/model/invoice_api_list_model.dart';
import 'package:caveo/features/invoice/model/invoice_api_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class MockInvoiceGateway extends Mock implements InvoiceGateway {}

// void main() {
//   group('GetInvoiceListUseCase', () {
//     setUpAll(() {
//       registerFallbackValue(
//         GetInvoiceListInput(page: 1, pageSize: 10),
//       );
//       registerFallbackValue(
//         IssueInvoiceGatewayInput(enterpriseId: 'test-enterprise-id'),
//       );
//     });

//     test('should return a list of invoices', () async {
//       final mockInvoiceGateway = MockInvoiceGateway();
//       final useCase = GetInvoiceListImpl(mockInvoiceGateway);

//       when(() => mockInvoiceGateway.getInvoices(any())).thenAnswer(
//         (_) async => Success(
//           InvoiceApiListModel(
//             metadata: Metadata(
//               totalData: 1,
//               totalPages: 1,
//               currentPage: 1,
//             ),
//             invoices: [
//               InvoiceApiModel(
//                 id: 1,
//                 status: InvoiceStatusApiModel(status: 'pending'),
//                 description: 'Payment for invoice 1',
//                 enterprise: EnterpriseAccountApiModel(
//                   documentNumber: '123456789',
//                   name: 'Enterprise 1',
//                   id: 1,
//                 ),
//                 issueAt: DateTime.now(),
//                 total: 100.0,
//               ),
//             ],
//           ),
//         ),
//       );

//       final response = await useCase.execute(page: 1, pageSize: 10);
//       expect(response.getOrDefault([]), isA<List<InvoiceEntity>>());
//       expect(response.getOrDefault([]).first.amount.value, 100);
//     });
//   });
// }
void main() {}
