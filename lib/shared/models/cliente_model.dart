import 'cep_info_model.dart';
import 'cnpj_info_model.dart';
import 'pessoa_model.dart';

class Cliente extends Pessoa {
  String? financialName;
  String? financialEmail;
  String? financialPhone;
  String? description;
  String? opening;

  String get personKindDescription {
    return personKind == 'JURIDICA' ? 'Pessoa Júridica' : 'Pessoa Física';
  }

  Cliente();

  Cliente.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    personKind = json['personKind'];
    name = json['name'] ?? '';
    commercialName = json['commercialName'];
    documentNumber = json['documentNumber'];
    municipalRegistration = json['municipalRegistration'];
    stateRegistration = json['stateRegistration'];
    phone = json['phone'];
    cep = json['cep'];
    uf = json['uf'];
    street = json['street'];
    number = json['number'];
    neighborhood = json['neighborhood'];
    complement = json['complement'];
    city = json['city'];
    municipalIbgeCode = json['municipalIbgeCode'];
    financialName = json['financialName'];
    financialEmail = json['financialEmail'];
    financialPhone = json['financialPhone'];
    description = json['description'];
    opening = json['opening'];
  }

  @override
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'personKind': personKind,
      'name': name,
      'commercialName': commercialName,
      'documentNumber': documentNumber,
      'municipalRegistration': municipalRegistration,
      'stateRegistration': stateRegistration,
      'phone': phone,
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
      'description': description,
      'opening': opening,
    };
  }

  void importCNPJResult(CNPJInfo info) {
    name = info.nome;
    city = info.municipio;
    uf = info.uf;
    commercialName = info.fantasia;
  }

  void importCEPResult(CEPInfo info) {
    municipalIbgeCode = info.codigoIbge;
    neighborhood = info.bairro ?? '';
    city = info.nomeLocalidade ?? '';
    street = info.nomeLogradouro ?? '';
    uf = info.uf ?? '';
    cep = info.cep ?? '';
  }

  String address() {
    final linhas = [
      street ?? 'Ausente',
      number ?? 'Ausente',
      neighborhood ?? 'Ausente',
      '$city-$uf',
    ];

    return linhas.join(', ');
  }
}
