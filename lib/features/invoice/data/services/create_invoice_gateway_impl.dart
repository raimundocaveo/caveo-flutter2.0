import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/v2/async_http_client.dart';
import '../../../../support/extensions/async_result_exception.dart';
import 'create_invoice_gateway.dart';

class InvoiceAlreadyExistsError implements Exception {
  InvoiceAlreadyExistsError(this.message);

  final String message;
}

class CreateInvoiceGatewayImpl implements CreateInvoiceGateway {
  final AsyncHttpClient httpClient;

  CreateInvoiceGatewayImpl({
    required this.httpClient,
  });

  @override
  AsyncResult<CreateInvoiceGatewayOutput> createInvoice(
      CreateInvoiceGatewayInput invoice) async {
    final body = invoice.toJson();
    try {
      final response = await httpClient.post(
        '/invoice',
        body: body,
      );

      return response.fold(
        (success) => Success(CreateInvoiceGatewayOutput(
          invoiceId: success.data['id'] as int,
        )),
        (error) {
          if (error is AsyncResultException &&
              error.message.contains('Invoice already exists')) {
            return Failure(InvoiceAlreadyExistsError(
              'Já existe uma nota fiscal com os mesmos dados. Para emitir esta nota fiscal, altere ao menos a data, o cliente, a descrição ou o valor.',
            ));
          }
          return Failure(
              CreateInvoiceGatewayError('Erro ao criar a nota fiscal'));
        },
      );
    } on Object catch (_) {
      return Failure(CreateInvoiceGatewayError('Erro ao criar a nota fiscal'));
    }
  }
}
