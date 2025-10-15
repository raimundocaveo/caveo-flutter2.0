import 'package:result_dart/result_dart.dart';

import '../../../../../shared/services/v2/async_http_client.dart';
import 'edit_payer_repository.dart';

class EditPayerRepositoryImpl implements EditPayerRepository {
  final AsyncHttpClient httpClient;

  EditPayerRepositoryImpl(this.httpClient);

  @override
  AsyncResult<Unit> updateBusinessPayer({
    required String payerId,
    required String targetEnterprise,
    String? email,
    String? cep,
    String? city,
    String? neighborhood,
    String? number,
    String? state,
    String? street,
    String? cnpj,
    String? municipalRegistration,
    String? uf,
  }) async {
    final response = await httpClient.put(
      '/general/payer/$payerId',
      body: {
        if (email != null) 'email': email,
        if (cep != null) 'cep': cep,
        if (city != null) 'city': city,
        if (neighborhood != null) 'neighborhood': neighborhood,
        if (number != null) 'number': number,
        if (state != null) 'state': state,
        if (street != null) 'street': street,
        'enterprise': {
          'documentNumber': targetEnterprise,
        },
        if (municipalRegistration != null)
          'municipalRegistration': municipalRegistration,
        if (uf != null) 'uf': uf,
      },
    );

    return response.fold(
      (success) => const Success(unit),
      (failure) => Failure(failure),
    );
  }

  @override
  AsyncResult<Unit> updatePersonalPayerEmail({
    required String payerId,
    required String email,
  }) async {
    final response = await httpClient.put(
      '/general/payer/$payerId',
      body: {
        'email': email,
      },
    );

    return response.fold(
      (success) => const Success(unit),
      (failure) => Failure(failure),
    );
  }
}
