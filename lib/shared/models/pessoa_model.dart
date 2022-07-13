import 'model.dart';

class Pessoa extends Model {
  @override
  String id;
  String createdAt;
  String updatedAt;
  String personKind;
  String name;
  String commercialName;
  String documentNumber;
  String municipalRegistration;
  String stateRegistration;
  String email;
  String phone;
  String cep;
  String uf;
  String street;
  String number;
  String neighborhood;
  String complement;
  String city;
  String municipalIbgeCode;

  Pessoa({
    this.id,
    this.createdAt,
    this.updatedAt,
    this.personKind,
    this.name,
    this.commercialName,
    this.documentNumber,
    this.municipalRegistration,
    this.stateRegistration,
    this.email,
    this.phone,
    this.cep,
    this.uf,
    this.street,
    this.number,
    this.neighborhood,
    this.complement,
    this.city,
    this.municipalIbgeCode,
  });

  Pessoa.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    personKind = json['personKind'];
    name = json['name'];
    commercialName = json['commercialName'];
    documentNumber = json['documentNumber'];
    municipalRegistration = json['municipalRegistration'];
    stateRegistration = json['stateRegistration'];
    phone = json['phone'];
    cep = json['cep'];
    uf = json['uf'];
    email = json['email'];
    street = json['street'];
    number = json['number'];
    neighborhood = json['neighborhood'];
    complement = json['complement'];
    city = json['city'];
    municipalIbgeCode = json['municipalIbgeCode'];

    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  @override
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['personKind'] = personKind;
    data['name'] = name;
    data['commercialName'] = commercialName;
    data['documentNumber'] = documentNumber;
    data['municipalRegistration'] = municipalRegistration;
    data['stateRegistration'] = stateRegistration;
    data['email'] = email;
    data['phone'] = phone;
    data['cep'] = cep;
    data['uf'] = uf;
    data['street'] = street;
    data['number'] = number;
    data['neighborhood'] = neighborhood;
    data['complement'] = complement;
    data['city'] = city;
    data['municipalIbgeCode'] = municipalIbgeCode;
    return data;
  }
}
