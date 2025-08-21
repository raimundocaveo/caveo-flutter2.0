import 'package:result_dart/result_dart.dart';

class CreateNaturalPersonInput {
  final String cpf;
  final String name;

  final String street;
  final int number;
  final String neighborhood;
  final String uf;
  final String cityCode;
  final String cep;

  final String cnpj;

  CreateNaturalPersonInput({
    required this.cpf,
    required this.name,
    required this.street,
    required this.number,
    required this.neighborhood,
    required this.uf,
    required this.cityCode,
    required this.cep,
    required this.cnpj,
  });

  Map<String, dynamic> toJson() {
    return {
      'cnpj': '',
      'cpf': cpf,
      'name': name,
      'email': '',
      'street': street,
      'number': number,
      'neighborhood': neighborhood,
      'uf': uf,
      'cityCode': cityCode,
      'cep': cep,
      'municipalRegistration': '',
      'enterprise': {
        'documentNumber': cnpj,
      },
    };
  }
}

abstract class CreateNaturalPersonRepository {
  AsyncResult<Unit> createPayer(
    CreateNaturalPersonInput payerData,
  );
}
