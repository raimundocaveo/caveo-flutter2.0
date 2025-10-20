import 'package:result_dart/result_dart.dart';

abstract class CancelInvoiceRepository {
  AsyncResult<Unit> cancelInvoice(int invoiceId);
}
