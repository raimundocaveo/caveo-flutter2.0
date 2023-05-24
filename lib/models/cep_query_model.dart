// ignore_for_file: public_member_api_docs, sort_constructors_first

class CepQueryModel {
  final String uf;
  final String type;
  final String city;
  final String name;
  final String cepNumber;
  final String ibgeCode;
  final String addressType;
  final String addressName;
  final String district;
  final String description;

  CepQueryModel.fromMap(Map<String, dynamic> map)
      : uf = map['uf'],
        city = map['nome_localidade'],
        name = map['nome'] ?? '',
        type = map['tipo'],
        cepNumber = map['cep'],
        ibgeCode = map['codigo_ibge'],
        addressType = map['tipo_logradouro'],
        addressName = map['nome_logradouro'],
        district = map['bairro'],
        description = map['descricao'];
}
