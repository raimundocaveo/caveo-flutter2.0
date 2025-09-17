import 'package:result_dart/result_dart.dart';

class CreateEnterpriseInput {
  final String targetCNPJ;
  final String name;
  final String email;
  final String street;
  final int number;
  final String neighborhood;
  final String uf;
  final String cityCode;
  final String cep;
  final String municipalRegistration;
  final String cnpj;

  CreateEnterpriseInput({
    required this.targetCNPJ,
    required this.name,
    required this.email,
    required this.street,
    required this.number,
    required this.neighborhood,
    required this.uf,
    required this.cityCode,
    required this.cep,
    required this.municipalRegistration,
    required this.cnpj,
  });

  Map<String, dynamic> toJson() {
    return {
      'cnpj': targetCNPJ,
      'cpf': '',
      'name': name,
      'email': email,
      'street': street,
      'number': number,
      'neighborhood': neighborhood,
      'uf': uf,
      'cityCode': cityCode,
      'cep': cep,
      'municipalRegistration': municipalRegistration,
      'enterprise': {
        'documentNumber': cnpj,
      },
    };
  }
}

abstract class CreateEnterpriseRepository {
  AsyncResult<Unit> createPayer(
    CreateEnterpriseInput payerData,
  );
}
