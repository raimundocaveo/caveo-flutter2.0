class ZipCode {
  String zipCode;
  String type;
  String name;
  String uf;
  String localName;
  String ibgeCode;
  String typeStreet;
  String streetName;
  String neighborhood;
  String description;

  ZipCode.fromMap(Map<String, dynamic> map)
      : zipCode = map['cep'],
        type = map['tipo'],
        name = map['nome'],
        uf = map['uf'],
        localName = map['nome_localidade'],
        ibgeCode = map['codigo_ibge'],
        typeStreet = map['tipo_logradouro'],
        streetName = map['nome_logradouro'],
        neighborhood = map['bairro'],
        description = map['descricao'];
}
