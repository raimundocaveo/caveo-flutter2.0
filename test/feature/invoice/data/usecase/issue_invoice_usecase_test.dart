import 'package:caveo/features/invoice/data/repository/issue_invoice_repository.dart';
import 'package:caveo/features/invoice/data/usecase/issue_invoice.dart';
import 'package:caveo/features/invoice/data/usecase/issue_invoice_impl.dart';
import 'package:caveo/features/invoice/domain/entities/invoice.dart';
import 'package:caveo/shared/services/event_analytics/event_analytics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class MockIssueInvoiceRepository extends Mock
    implements IssueInvoiceRepository {}

class MockAnalyticsEvents extends Mock implements EventAnalytics {}

InvoiceEntity createFakeInvoice() {
  return InvoiceEntity.create(
    enterpriseId: 'enterprise123',
    serviceInvoiceId: 'service123',
    amount: 100.0,
    description: 'Test Invoice',
    issueDate: DateTime.now(),
  );
}

void main() {
  group('IssueInvoiceUseCase', () {
    late MockIssueInvoiceRepository repository;

    setUpAll(() {
      registerFallbackValue(createFakeInvoice());

      registerFallbackValue(<String, dynamic>{});
    });

    setUp(() {
      repository = MockIssueInvoiceRepository();
    });

    test('should issue an invoice successfully', () async {
      const invoiceId = '1234456';
      when(() => repository.execute(any())).thenAnswer(
        (_) async =>
            Success(IssueInvoiceRepositoryOutput(invoiceId: invoiceId)),
      );
      final spy = MockAnalyticsEvents();

      when(() => spy.trackEvent(any(), parameters: any(named: 'parameters')))
          .thenAnswer((_) async => const Success(unit));

      final useCase =
          IssueInvoiceUseCaseImpl(repository: repository, eventAnalytics: spy);

      final result = await useCase.execute(createFakeInvoice());
      expect(result, isA<Success>());
      expect(
        result,
        isA<Success<IssueInvoiceUseCaseOutput, Object>>().having(
          (data) => data.getOrNull().invoiceId,
          'invoiceId',
          invoiceId,
        ),
      );
    });

    test('Should create a invoice and emit event', () async {
      const invoiceId = '123';
      when(() => repository.execute(any())).thenAnswer(
        (_) async =>
            Success(IssueInvoiceRepositoryOutput(invoiceId: invoiceId)),
      );

      final spy = MockAnalyticsEvents();

      when(() => spy.trackEvent(any(), parameters: any(named: 'parameters')))
          .thenAnswer((_) async => const Success(unit));

      final useCase = IssueInvoiceUseCaseImpl(
        repository: repository,
        eventAnalytics: spy,
      );

      final result = await useCase.execute(createFakeInvoice());
      expect(result, isA<Success>());
      expect(
        result,
        isA<Success<IssueInvoiceUseCaseOutput, Object>>().having(
          (data) => data.getOrNull().invoiceId,
          'invoiceId',
          invoiceId,
        ),
      );
      verify(
        () => spy.trackEvent(
          any(that: contains(CommonEventsAnalytics.finished.value)),
          parameters: {'invoice_id': invoiceId},
        ),
      ).called(1);
    });
  });
}
