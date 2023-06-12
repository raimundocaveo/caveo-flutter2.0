import 'company_activity.dart';

class CompanyData {
  final CompanyActivity? activity;
  final String name;
  final String cnpj;
  final String number;
  final String street;
  final String zipCode;
  final String situation;
  final String neighbourhood;
  final String? city;
  final String? comercialName;
  final String? legalNature;
  final String? openning;
  final String? uf;
  final String? municipalRegistration;
  final String? municipalIbgeCode;
  final String? stateRegistration;

  CompanyData.fromMap(Map<String, dynamic> map)
      : name = map['nome'],
        activity = CompanyActivity.fromMap(map['atividade_principal'].first),
        situation = map['situacao'],
        street = map['logradouro'],
        neighbourhood = map['bairro'],
        number = map['numero'],
        zipCode = map['cep'],
        city = map['municipio'],
        comercialName = map['fantasia'],
        legalNature = map['natureza_juridica'],
        openning = map['abertura'],
        uf = map['uf'],
        municipalIbgeCode = map['municipalIbgeCode'],
        municipalRegistration = map[''],
        stateRegistration = map[''],
        cnpj = map['cnpj'];

  CompanyData({
    required this.name,
    required this.cnpj,
    required this.situation,
    required this.number,
    required this.zipCode,
    required this.street,
    required this.neighbourhood,
    this.uf,
    this.city,
    this.activity,
    this.openning,
    this.legalNature,
    this.comercialName,
    this.stateRegistration,
    this.municipalIbgeCode,
    this.municipalRegistration,
  });
}
