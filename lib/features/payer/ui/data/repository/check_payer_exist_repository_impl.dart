import 'package:result_dart/result_dart.dart';

import '../../../../../shared/services/v2/async_http_client.dart';
import 'check_payer_exist_repository.dart';

class CheckPayerExistRepositoryImpl implements CheckPayerExistRepository {
  final AsyncHttpClient _httpClient;
  CheckPayerExistRepositoryImpl(
    this._httpClient,
  );

  @override
  AsyncResult<Unit> canCreatePayer(CheckPayerExistInputRepository input) async {
    final result = await _httpClient.get(
      '/general/enterprise/${input.documentNumber}/check-payer/${input.payerDocumentNumber}',
    );

    return result.fold(
      (success) {
        final bool exists = success.data['exists'] ?? false;

        if (exists) {
          return Failure(Exception('Pagador já existe'));
        }

        return const Success(unit);
      },
      (failure) =>
          Failure(Exception('Erro ao verificar se o pagador pode ser criado')),
    );
  }
}
