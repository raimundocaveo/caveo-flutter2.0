// ignore_for_file: public_member_api_docs, sort_constructors_first

class ZipCodeQueryModel {
  final String uf;
  final String type;
  final String city;
  final String name;
  final String zipCode;
  final String ibgeCode;
  final String addressType;
  final String addressName;
  final String district;
  final String description;

  ZipCodeQueryModel.fromMap(Map<String, dynamic> map)
      : uf = map['uf'],
        city = map['nome_localidade'],
        name = map['nome'] ?? '',
        type = map['tipo'],
        zipCode = map['cep'],
        ibgeCode = map['codigo_ibge'],
        addressType = map['tipo_logradouro'],
        addressName = map['nome_logradouro'],
        district = map['bairro'],
        description = map['descricao'];
}
