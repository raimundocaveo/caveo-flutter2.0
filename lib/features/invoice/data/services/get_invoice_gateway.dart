import 'package:result_dart/result_dart.dart';

import '../../model/invoice_api_model.dart';

abstract class GetInvoiceGateway {
  AsyncResult<InvoiceApiModel> getInvoice(String id);
}
