import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/v2/async_http_client.dart';
import 'update_invoice_gateway.dart';

class UpdateInvoiceGatewayImpl implements UpdateInvoiceGateway {
  final AsyncHttpClient httpClient;

  UpdateInvoiceGatewayImpl({
    required this.httpClient,
  });

  @override
  AsyncResult<Unit> updateInvoice(UpdateInvoiceGatewayInput invoice) async {
    final body = invoice.toJson();
    final response = httpClient.put(
      '/invoice/${invoice.id}',
      body: body,
    );

    return response.fold(
      (success) => const Success(unit),
      (error) => Failure(UpdateInvoiceGatewayError(
          'Ocorreu um erro ao atualizar a nota fiscal')),
    );
  }
}
