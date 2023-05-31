class Client {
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

  Map<String, dynamic> toMap() {
    return {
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
