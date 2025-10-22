import 'package:result_dart/result_dart.dart';
import '../../../../../shared/services/v2/async_http_client.dart';

import '../models/payer_api_model.dart';
import 'get_payer_by_document_number_repository.dart';

class GetPayerByDocumentNumberRepositoryImpl
    implements GetPayerByDocumentNumberRepository {
  final AsyncHttpClient _httpClient;

  GetPayerByDocumentNumberRepositoryImpl(
    this._httpClient,
  );

  @override
  AsyncResult<PayerAPIModel> execute(
    String documentNumber,
    String payerDocumentNumber,
  ) async {
    try {
      final response = await _httpClient.get(
        '/general/enterprise/$documentNumber/payer/$payerDocumentNumber',
      );

      if (response.isError()) {
        return Failure(Exception('Erro ao buscar pagador'));
      }

      final data = response.getOrNull()?.data;
      if (data == null) {
        return Failure(Exception('Pagador não encontrado'));
      }

      final payer = PayerAPIModel.fromJson(data);
      return Success(payer);
    } on Exception catch (_) {
      return Failure(Exception('Erro ao buscar pagador'));
    }
  }
}
