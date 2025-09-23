import 'package:result_dart/result_dart.dart';
import '../../../../shared/services/v2/async_http_client.dart';
import 'create_enterprise_repository.dart';

class CreateEnterpriseRepositoryImpl implements CreateEnterpriseRepository {
  final AsyncHttpClient httpClient;

  CreateEnterpriseRepositoryImpl(this.httpClient);

  @override
  AsyncResult<Unit> createPayer(
    CreateEnterpriseInput payerData,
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
