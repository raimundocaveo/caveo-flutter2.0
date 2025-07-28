import 'package:result_dart/result_dart.dart';

import '../../domain/entities/invoice.dart';

class GetMostRecentIssueInvoiceRepositoryOutput {
  final String invoiceId;

  GetMostRecentIssueInvoiceRepositoryOutput({required this.invoiceId});
}

abstract class GetMostRecentIssueInvoiceRepository {
  AsyncResult<GetMostRecentIssueInvoiceRepositoryOutput> execute(
    InvoiceEntity invoice,
  );
}
