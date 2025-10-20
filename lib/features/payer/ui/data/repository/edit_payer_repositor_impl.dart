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
    Address? address,
    String? cnpj,
    String? municipalRegistration,
    String? uf,
  }) async {
    final response = await httpClient.put(
      '/general/payer/$payerId',
      body: {
        if (email != null) 'email': email,
        'enterprise': {
          'documentNumber': targetEnterprise,
        },
        if (address?.cep != null) 'cep': address?.cep,
        if (address?.city != null) 'city': address?.city,
        if (address?.neighborhood != null)
          'neighborhood': address?.neighborhood,
        if (address?.number != null) 'number': address?.number,
        if (address?.state != null) 'state': address?.state,
        if (address?.street != null) 'street': address?.street,
        if (municipalRegistration != null)
          'municipalRegistration': municipalRegistration,
        if (cnpj != null) 'documentNumber': cnpj,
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
    required String? name,
    required String? cpf,
    required Address? address,
    required String targetEnterprise,
  }) async {
    final response = await httpClient.put(
      '/general/payer/$payerId',
      body: {
        if (name != null) 'name': name,
        if (cpf != null) 'cpf': cpf,
        if (address?.cep != null) 'cep': address?.cep,
        if (address?.city != null) 'city': address?.city,
        if (address?.complement != null) 'complement': address?.complement,
        if (address?.neighborhood != null)
          'neighborhood': address?.neighborhood,
        if (address?.number != null) 'number': address?.number,
        if (address?.state != null) 'state': address?.state,
        if (address?.street != null) 'street': address?.street,
        'enterprise': {
          'documentNumber': targetEnterprise,
        },
      },
    );

    return response.fold(
      (success) => const Success(unit),
      (failure) => Failure(failure),
    );
  }
}
