import 'package:result_dart/result_dart.dart';

import '../../domain/entities/invoice.dart';

abstract class GetInvoiceList {
  AsyncResult<List<InvoiceEntity>> execute({
    required int page,
    required int pageSize,
  });
}
