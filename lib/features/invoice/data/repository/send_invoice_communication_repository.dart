import 'package:result_dart/result_dart.dart';

abstract class SendInvoiceCommunicationRepository {
  AsyncResult<Unit> send(
    int invoiceId,
  );
}
