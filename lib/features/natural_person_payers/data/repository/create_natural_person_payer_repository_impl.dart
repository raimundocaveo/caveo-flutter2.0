import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/v2/async_http_client.dart';
import 'create_natural_person_payer_repository.dart';

class CreateNaturalPersonRepositoryImpl
    implements CreateNaturalPersonRepository {
  final AsyncHttpClient httpClient;

  CreateNaturalPersonRepositoryImpl(this.httpClient);

  @override
  AsyncResult<Unit> createPayer(
    CreateNaturalPersonInput payerData,
  ) async {
    final response = await httpClient.post(
      '/general/payer',
      body: payerData.toJson(),
    );

    return response.fold(
      (success) => const Success(unit),
      (failure) => Failure(failure),
    );
  }
}
