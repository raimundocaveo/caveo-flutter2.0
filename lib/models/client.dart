class Client {
  String? situation;
  String? personKind;
  String? name;
  String? commercialName;
  String? documentNumber;
  String? municipalRegistration;
  String? stateRegistration;
  String? cep;
  String? uf;
  String? street;
  String? number;
  String? neighborhood;
  String? complement;
  String? city;
  String? municipalIbgeCode;
  String? financialName;
  String? financialEmail;
  String? financialPhone;

  Client({
    this.situation,
    this.personKind,
    this.name,
    this.commercialName,
    this.documentNumber,
    this.municipalRegistration,
    this.stateRegistration,
    this.cep,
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
      'situation': situation,
      'personKind': personKind,
      'name': name,
      'commercialName': commercialName,
      'documentNumber': documentNumber,
      'municipalRegistration': municipalRegistration,
      'stateRegistration': stateRegistration,
      'cep': cep,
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
