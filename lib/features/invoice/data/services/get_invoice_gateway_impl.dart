import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/v2/async_http_client.dart';

import '../../model/invoice_api_list_model.dart';
import '../../model/invoice_api_model.dart';
import '../../model/invoice_detail_api_model.dart';
import 'get_invoice_gateway.dart';

class InvoiceModel {
  final String enterpriseId;

  InvoiceModel({
    required this.enterpriseId,
  });
}

class GetInvoiceGatewayImpl implements GetInvoiceGateway {
  final AsyncHttpClient _httpClient;

  GetInvoiceGatewayImpl({
    required AsyncHttpClient httpClient,
  }) : _httpClient = httpClient;

  @override
  AsyncResult<InvoiceDetailApiModel> getInvoice(String id) async {
    final response = await _httpClient.get(
      '/invoice/$id',
    );

    try {
      return response.fold(
        (data) {
          final result = InvoiceDetailApiModel.fromJson(data.data);

          return Success(result);
        },
        (_) => Failure(Exception('Falha ao emitir fatura')),
      );
    } on Object catch (e) {
      return Failure(Exception('Erro ao emitir fatura: ${e.toString()}'));
    }
  }
}
