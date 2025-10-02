import 'package:result_dart/result_dart.dart';

abstract class InvoiceToBeReceivedRepository {
  AsyncResult<Unit> fetchInvoicesToBeReceived();
}
