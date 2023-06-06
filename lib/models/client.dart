class Client {
  final String? id;
  final String? opening;
  final String? situation;
  final String? personKind;
  final String? name;
  final String? commercialName;
  final String? documentNumber;
  final String? municipalRegistration;
  final String? stateRegistration;
  final String? zipCode;
  final String? uf;
  final String? street;
  final String? number;
  final String? neighborhood;
  final String? complement;
  final String? city;
  final String? municipalIbgeCode;
  final String? financialName;
  final String? financialEmail;
  final String? financialPhone;

  Client({
    this.id,
    this.opening,
    this.situation,
    this.personKind,
    this.name,
    this.commercialName,
    this.documentNumber,
    this.municipalRegistration,
    this.stateRegistration,
    this.zipCode,
    this.uf,
    this.street,
    this.number,
    this.neighborhood,
    this.complement,
    this.city,
    this.municipalIbgeCode,
    this.financialName,
    this.financialEmail,
    this.financialPhone,
  });

  Client.fromMap(Map<String, dynamic> map)
      : id = map['id'].toString(),
        opening = map['opening'],
        situation = map['situation'],
        personKind = map['personKind'],
        name = map['name'],
        commercialName = map['commercialName'],
        documentNumber = map['documentNumber'],
        municipalRegistration = map['municipalRegistration'],
        stateRegistration = map['stateRegistration'],
        zipCode = map['cep'],
        uf = map['uf'],
        street = map['street'],
        number = map['number'],
        neighborhood = map['neighborhood'],
        complement = map['complement'],
        city = map['city'],
        municipalIbgeCode = map['municipalIbgeCode'],
        financialName = map['financialName'],
        financialEmail = map['financialEmail'],
        financialPhone = map['financialPhone'];

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'opening': opening,
      'situation': situation,
      'personKind': personKind,
      'name': name,
      'commercialName': commercialName,
      'documentNumber': documentNumber,
      'municipalRegistration': municipalRegistration,
      'stateRegistration': stateRegistration,
      'cep': zipCode,
      'uf': uf,
      'street': street,
      'number': number,
      'neighborhood': neighborhood,
      'complement': complement,
      'city': city,
      'municipalIbgeCode': municipalIbgeCode,
      'financialName': financialName,
      'financialEmail': financialEmail,
      'financialPhone': financialPhone,
    };
  }
}
