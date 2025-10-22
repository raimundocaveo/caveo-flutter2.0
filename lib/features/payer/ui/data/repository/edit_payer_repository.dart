import 'package:result_dart/result_dart.dart';

class Address {
  final String? cep;
  final String? city;
  final String? neighborhood;
  final String? number;
  final String? state;
  final String? street;
  final String? complement;

  Address({
    required this.cep,
    required this.city,
    required this.neighborhood,
    required this.number,
    required this.state,
    required this.street,
    required this.complement,
  });
}

abstract class EditPayerRepository {
  AsyncResult<Unit> updateBusinessPayer({
    required String payerId,
    required String targetEnterprise,
    String? email,
    Address? address,
    String? cnpj,
    String? municipalRegistration,
    String? uf,
  });

  AsyncResult<Unit> updatePersonalPayerEmail({
    required String payerId,
    required String? name,
    required String? cpf,
    required Address? address,
    required String targetEnterprise,
  });
}
