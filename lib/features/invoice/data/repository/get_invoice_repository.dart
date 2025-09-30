import 'package:result_dart/result_dart.dart';
import '../../ui/model/invoice_detail.dart';

abstract class GetInvoiceRepository {
  AsyncResult<InvoiceDetail> getInvoiceById(String invoiceId);
}
