import 'package:result_dart/result_dart.dart';

import '../../domain/entities/invoice.dart';

class IssueInvoiceRepositoryOutput {
  final String invoiceId;

  IssueInvoiceRepositoryOutput({required this.invoiceId});
}

abstract class IssueInvoiceRepository {
  AsyncResult<IssueInvoiceRepositoryOutput> execute(InvoiceEntity invoice);
}
