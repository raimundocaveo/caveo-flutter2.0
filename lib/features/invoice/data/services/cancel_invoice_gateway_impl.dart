import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/v2/async_result_client.dart';
import 'cancel_invoice_gateway.dart';

class CancelInvoiceGatewayImpl implements CancelInvoiceGateway {
  final AsyncResultClient _asyncResultClient;
  CancelInvoiceGatewayImpl({
    required AsyncResultClient client,
  }) : _asyncResultClient = client;

  @override
  AsyncResult<Unit> cancelInvoice(CancelInvoiceGatewayInput input) async {
    try {
      final response = await _asyncResultClient.post(
        '/invoice/cancel',
        body: input.toJson(),
      );

      return response.fold(
        (success) => const Success(unit),
        (failure) => Failure(failure),
      );
    } on Exception catch (e) {
      return Failure(e);
    }
  }
}
