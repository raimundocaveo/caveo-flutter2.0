import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/v2/async_http_client.dart';
import '../../model/invoice_api_list_model.dart';
import '../../model/invoice_api_model.dart';
import 'invoice_gateway.dart';

class InvoiceModel {
  final String enterpriseId;

  InvoiceModel({
    required this.enterpriseId,
  });
}

class InvoiceGatewayImpl implements InvoiceGateway {
  final AsyncHttpClient _httpClient;

  InvoiceGatewayImpl({
    required AsyncHttpClient httpClient,
  }) : _httpClient = httpClient;

  @override
  AsyncResult<InvoiceApiModel> getMostRecentIssueInvoice(
    IssueInvoiceGatewayInput input,
  ) async {
    try {
      final response = await _httpClient.get(
        '/invoice/most-recent',
        queryParameters: {
          'enterprise.documentNumber': input.documentNumber,
          'relations': ['enterprise', 'payer'],
          'status': 'emitted'
        },
      );

      return response.fold(
        (data) => Success(InvoiceApiModel.fromJson(data.data)),
        (_) => Failure(Exception('Falha ao emitir fatura')),
      );
    } on Object catch (e) {
      return Failure(Exception('Erro ao emitir fatura: ${e.toString()}'));
    }
  }

  @override
  AsyncResult<InvoiceApiListModel> getInvoices(
    GetInvoiceListInput input,
  ) async {
    final response = await _httpClient.get(
      '/invoice/enterprise/${input.documentNumber}/month/${input.date.month}/year/${input.date.year}',
      queryParameters: {
        'page': input.page.toString(),
        'pageSize': input.pageSize.toString(),
        'relations': ['enterprise', 'payer']
      },
    );

    if (response.isError()) {
      return Failure(Exception('Falha ao buscar faturas'));
    }

    try {
      return Success(
        InvoiceApiListModel.fromJson(response.getOrNull()?.data),
      );
    } on Exception catch (e) {
      return Failure(Exception('Falha ao buscar faturas: ${e.toString()}'));
    }
  }
}
