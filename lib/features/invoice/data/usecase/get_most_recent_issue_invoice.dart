import 'package:result_dart/result_dart.dart';
import '../../domain/entities/invoice.dart';

class GetMostRecentIssueInvoiceUseCaseOutput {
  final String invoiceId;

  GetMostRecentIssueInvoiceUseCaseOutput({required this.invoiceId});
}

abstract class GetMostRecentIssueInvoiceUseCase {
  AsyncResult<GetMostRecentIssueInvoiceUseCaseOutput> execute(
      InvoiceEntity invoice);
}
