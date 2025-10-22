import 'package:result_dart/result_dart.dart';
import 'package:result_dart/src/types.dart';

import 'package:result_dart/src/unit.dart';

import '../../../../../shared/services/v2/async_http_client.dart';
import 'delete_payer_repository.dart';

class DeletePayerRepositoryImpl implements DeletePayerRepository {
  final AsyncHttpClient httpClient;

  DeletePayerRepositoryImpl(this.httpClient);

  @override
  AsyncResult<Unit> deletePayer(String id) async {
    final response = await httpClient.delete('/general/payer/$id');

    return response.fold(
      (success) => const Success(unit),
      (failure) => Failure(failure),
    );
  }
}
