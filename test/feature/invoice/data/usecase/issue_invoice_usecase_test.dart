import 'package:caveo/features/invoice/data/repository/get_most_recent_issue_invoice_repository.dart';
import 'package:caveo/features/invoice/data/usecase/get_most_recent_issue_invoice.dart';
import 'package:caveo/features/invoice/data/usecase/get_most_recent_issue_invoice_impl.dart';
import 'package:caveo/features/invoice/domain/entities/invoice.dart';
import 'package:caveo/shared/services/event_analytics/event_analytics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class MockIssueInvoiceRepository extends Mock
    implements GetMostRecentIssueInvoiceRepository {}

class MockAnalyticsEvents extends Mock implements EventAnalytics {}

void main() {}
// InvoiceEntity createFakeInvoice() {
//   return InvoiceEntity.create(
//     id: 'invoice123',
//     status: 'pending',
//     enterpriseId: 'enterprise123',
//     amount: 100.0,
//     description: 'Test Invoice',
//     issueDate: DateTime.now(),
//   );
// }

// void main() {
//   group('IssueInvoiceUseCase', () {
//     late MockIssueInvoiceRepository repository;

//     setUpAll(() {
//       registerFallbackValue(createFakeInvoice());

//       registerFallbackValue(<String, dynamic>{});
//     });

//     setUp(() {
//       repository = MockIssueInvoiceRepository();
//     });

//     test('should issue an invoice successfully', () async {
//       const invoiceId = '1234456';
//       when(() => repository.execute(any())).thenAnswer(
//         (_) async => Success(
//             GetMostRecentIssueInvoiceRepositoryOutput(invoiceId: invoiceId)),
//       );
//       final spy = MockAnalyticsEvents();

//       when(() => spy.trackEvent(any(), parameters: any(named: 'parameters')))
//           .thenAnswer((_) async => const Success(unit));

//       final useCase = GetMostIssueInvoiceUseCaseImpl(
//           repository: repository, eventAnalytics: spy);

//       final result = await useCase.execute(createFakeInvoice());
//       expect(result, isA<Success>());
//       expect(
//         result,
//         isA<Success<GetMostRecentIssueInvoiceUseCaseOutput, Object>>().having(
//           (data) => data.getOrNull().invoiceId,
//           'invoiceId',
//           invoiceId,
//         ),
//       );
//     });

//     test('Should create a invoice and emit event', () async {
//       const invoiceId = '123';
//       when(() => repository.execute(any())).thenAnswer(
//         (_) async => Success(
//             GetMostRecentIssueInvoiceRepositoryOutput(invoiceId: invoiceId)),
//       );

//       final spy = MockAnalyticsEvents();

//       when(() => spy.trackEvent(any(), parameters: any(named: 'parameters')))
//           .thenAnswer((_) async => const Success(unit));

//       final useCase = GetMostIssueInvoiceUseCaseImpl(
//         repository: repository,
//         eventAnalytics: spy,
//       );

//       final result = await useCase.execute(createFakeInvoice());
//       expect(result, isA<Success>());
//       expect(
//         result,
//         isA<Success<GetMostRecentIssueInvoiceUseCaseOutput, Object>>().having(
//           (data) => data.getOrNull().invoiceId,
//           'invoiceId',
//           invoiceId,
//         ),
//       );
//       verify(
//         () => spy.trackEvent(
//           any(that: contains(CommonEventsAnalytics.finished.value)),
//           parameters: {'invoice_id': invoiceId},
//         ),
//       ).called(1);
//     });
//   });
// }
