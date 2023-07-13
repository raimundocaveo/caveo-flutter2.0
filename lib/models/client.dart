class Client {
  final int? id;
  String name;
  final String personKind;
  final String zipCode;
  String street;
  String number;
  String documentNumber;
  String financialEmail;
  List<String>? extraEmails;
  String financialPhone;
  String? description;
  final String? uf;
  final String? city;
  final String? opening;
  final String? situation;
  final String? complement;
  final String? neighborhood;
  final String? financialName;
  final String? commercialName;
  final String? municipalIbgeCode;
  final String? stateRegistration;
  final String? municipalRegistration;

  Client({
    required this.personKind,
    required this.name,
    required this.documentNumber,
    required this.zipCode,
    required this.street,
    required this.number,
    required this.financialEmail,
    required this.financialPhone,
    this.extraEmails,
    this.description,
    this.id,
    this.uf,
    this.city,
    this.opening,
    this.situation,
    this.complement,
    this.neighborhood,
    this.financialName,
    this.commercialName,
    this.stateRegistration,
    this.municipalIbgeCode,
    this.municipalRegistration,
  });

  Client.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        opening = map['opening'],
        situation = map['situation'],
        personKind = map['personKind'],
        description = map['description'],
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
        extraEmails = List<String>.from(map['extraEmails']?.map((email) => email as String) ?? []),
        financialPhone = map['financialPhone'];

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'opening': opening,
      'situation': situation,
      'personKind': personKind,
      'description': description,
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
      'extraEmails': extraEmails,
      'financialPhone': financialPhone,
    };
  }

  static List<Client> fromMaps(List<dynamic> maps) {
    return maps.map((map) => Client.fromMap(map)).toList();
  }
}
