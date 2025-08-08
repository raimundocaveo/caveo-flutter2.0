import 'package:result_dart/result_dart.dart';
import '../../domain/entities/invoice.dart';

abstract class CreateInvoiceRepository {
  AsyncResult<Unit> createInvoice(
    String enterpriseDocumentNumber,
    InvoiceEntity invoice,
  );
}
