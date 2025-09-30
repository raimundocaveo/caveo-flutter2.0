import 'package:result_dart/result_dart.dart';
import '../../ui/model/invoice_list_item.dart';

abstract class GetInvoiceListRepository {
  AsyncResult<List<InvoiceListItem>> execute({
    required int page,
    required int pageSize,
    required String documentNumber,
    required DateTime date,
  });
}
