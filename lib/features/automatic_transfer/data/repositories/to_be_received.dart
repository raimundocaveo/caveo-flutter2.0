import 'package:result_dart/result_dart.dart';

import '../model/invoice_to_receive_dto.dart';

abstract class InvoiceToBeReceivedRepository {
  AsyncResult<List<InvoiceToReceiveDTO>> fetchInvoicesToBeReceived();
}
