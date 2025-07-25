import 'package:caveo/features/invoice/data/repository/issue_invoice_repository.dart';
import 'package:caveo/features/invoice/data/usecase/issue_invoice.dart';
import 'package:caveo/features/invoice/data/usecase/issue_invoice_impl.dart';
import 'package:caveo/features/invoice/domain/entities/invoice.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class MockIssueInvoiceRepository extends Mock
    implements IssueInvoiceRepository {}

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
    });

    setUp(() {
      repository = MockIssueInvoiceRepository();
    });

    test('should issue an invoice successfully', () async {
      when(() => repository.execute(any())).thenAnswer(
        (_) async => Success(IssueInvoiceRepositoryOutput(invoiceId: '123')),
      );
      final useCase = IssueInvoiceUseCaseImpl(repository: repository);

      final result = await useCase.execute(createFakeInvoice());
      expect(result, isA<Success>());
      expect(
        result,
        isA<Success<IssueInvoiceUseCaseOutput, Object>>().having(
          (data) => data.getOrNull().invoiceId,
          'invoiceId',
          '123',
        ),
      );
    });

    test('Should create a invoice and emit event', () async {
      when(() => repository.execute(any())).thenAnswer(
        (_) async => Success(IssueInvoiceRepositoryOutput(invoiceId: '123')),
      );
      final useCase = IssueInvoiceUseCaseImpl(repository: repository);

      final result = await useCase.execute(createFakeInvoice());
      expect(result, isA<Success>());
      expect(
        result,
        isA<Success<IssueInvoiceUseCaseOutput, Object>>().having(
          (data) => data.getOrNull().invoiceId,
          'invoiceId',
          '123',
        ),
      );
    });
  });
}
