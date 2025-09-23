import 'package:result_dart/result_dart.dart';

class CancelInvoiceGatewayInput {
  final int invoiceId;

  CancelInvoiceGatewayInput({
    required this.invoiceId,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': invoiceId,
    };
  }
}

abstract class CancelInvoiceGateway {
  AsyncResult<Unit> cancelInvoice(CancelInvoiceGatewayInput input);
}
