import 'package:result_dart/result_dart.dart';
import '../../model/invoice_detail_api_model.dart';

abstract class GetInvoiceGateway {
  AsyncResult<InvoiceDetailApiModel> getInvoice(String id);
}
