import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/v2/async_http_client.dart';
import 'create_invoice_gateway.dart';

class CreateInvoiceGatewayImpl implements CreateInvoiceGateway {
  final AsyncHttpClient httpClient;

  CreateInvoiceGatewayImpl({
    required this.httpClient,
  });

  @override
  AsyncResult<CreateInvoiceGatewayOutput> createInvoice(
      CreateInvoiceGatewayInput invoice) async {
    final body = invoice.toJson();
    final response = await httpClient.post(
      '/invoice',
      body: body,
    );

    return response.fold(
      (success) => Success(CreateInvoiceGatewayOutput(
        invoiceId: success.data['id'] as int,
      )),
      (error) => Failure(
          CreateInvoiceGatewayError('Ocorreu um erro ao criar a nota fiscal')),
    );
  }
}
