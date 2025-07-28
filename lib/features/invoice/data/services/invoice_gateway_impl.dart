import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/v2/async_http_client.dart';
import 'invoice_gateway.dart';

class InvoiceModel {
  final String enterpriseId;

  InvoiceModel({required this.enterpriseId});
}

class InvoiceGatewayImpl implements InvoiceGateway {
  final AsyncHttpClient _httpClient;

  InvoiceGatewayImpl({
    required AsyncHttpClient httpClient,
  }) : _httpClient = httpClient;

  @override
  AsyncResult<IssuedInvoiceOutput> getMostRecentIssueInvoice(
      IssueInvoiceGatewayInput input) async {
    final response = await _httpClient.post(
      '/invoices',
      body: input,
    );

    return response.fold(
      (data) => Success(IssuedInvoiceOutput(invoiceId: data.data.id)),
      (_) => Failure(Exception('Falha ao emitir fatura')),
    );
  }
}
