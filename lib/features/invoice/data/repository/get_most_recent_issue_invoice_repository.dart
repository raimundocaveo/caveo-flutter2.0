import 'package:result_dart/result_dart.dart';

import '../../domain/entities/invoice.dart';

abstract class GetMostRecentIssueInvoiceRepository {
  AsyncResult<InvoiceEntity> execute(String enterpriseId);
}
