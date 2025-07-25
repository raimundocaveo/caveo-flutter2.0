import 'package:result_dart/result_dart.dart';
import '../../domain/entities/invoice.dart';

class IssueInvoiceUseCaseOutput {
  final String invoiceId;

  IssueInvoiceUseCaseOutput({required this.invoiceId});
}

abstract class IssueInvoiceUseCase {
  AsyncResult<IssueInvoiceUseCaseOutput> execute(InvoiceEntity invoice);
}
