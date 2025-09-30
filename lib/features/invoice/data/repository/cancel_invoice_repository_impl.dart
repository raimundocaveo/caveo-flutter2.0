import 'package:result_dart/result_dart.dart';

import '../services/cancel_invoice_gateway.dart';
import 'cancel_invoice_repository.dart';

class CancelInvoiceRepositoryImpl implements CancelInvoiceRepository {
  final CancelInvoiceGateway _gateway;

  CancelInvoiceRepositoryImpl({
    required CancelInvoiceGateway gateway,
  }) : _gateway = gateway;

  @override
  AsyncResult<Unit> cancelInvoice(int invoiceId) async {
    return await _gateway.cancelInvoice(
      CancelInvoiceGatewayInput(invoiceId: invoiceId),
    );
  }
}
