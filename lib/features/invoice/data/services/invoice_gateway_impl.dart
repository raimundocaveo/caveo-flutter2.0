import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/v2/async_http_client.dart';
import '../../model/invoice_api_list_model.dart';
import '../../model/invoice_api_model.dart';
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
  AsyncResult<InvoiceApiModel> getMostRecentIssueInvoice(
      IssueInvoiceGatewayInput input) async {
    final response = await _httpClient.post(
      '/invoices',
      body: input,
    );

    return response.fold(
      (data) => Success(InvoiceApiModel.fromJson(data.data)),
      (_) => Failure(Exception('Falha ao emitir fatura')),
    );
  }

  @override
  AsyncResult<List<InvoiceApiModel>> getInvoices(
      IssueInvoiceGatewayInput input) async {
    final response = await _httpClient.post(
      '/invoices',
      body: input,
    );

    return response.fold(
      (data) => Success(
        InvoiceApiListModel.fromJson(data.data) as List<InvoiceApiModel>,
      ),
      (_) => Failure(Exception('Falha ao emitir fatura')),
    );
  }
}
