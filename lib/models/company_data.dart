import 'company_activity.dart';

class CompanyData {
  final CompanyActivity? activity;
  final String? name;
  final String? situation;
  final String? neighbourhood;
  final String? number;
  final String? zipCode;
  final String? street;
  final String? city;
  final String? comercialName;
  final String? legalNature;
  final String? openning;
  final String? uf;
  final String? cnpj;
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
    this.name,
    this.activity,
    this.situation,
    this.neighbourhood,
    this.number,
    this.zipCode,
    this.street,
    this.city,
    this.comercialName,
    this.legalNature,
    this.openning,
    this.uf,
    this.cnpj,
    this.stateRegistration,
    this.municipalIbgeCode,
    this.municipalRegistration,
  });
}
