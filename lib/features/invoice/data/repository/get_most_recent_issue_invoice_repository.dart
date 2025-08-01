import 'package:result_dart/result_dart.dart';
import '../../ui/model/invoice_list_item.dart';

abstract class GetMostRecentIssueInvoiceRepository {
  AsyncResult<InvoiceListItem> execute(String enterpriseId);
}
