import 'package:result_dart/result_dart.dart';

abstract class EditPayerRepository {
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
  });

  AsyncResult<Unit> updatePersonalPayerEmail({
    required String payerId,
    required String email,
  });
}
