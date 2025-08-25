import 'cep_info_model.dart';
import 'cnpj_info_model.dart';
import 'pessoa_model.dart';

class Empresa extends Pessoa {
  String? enterpriseDocument;
  String? opening;
  bool? hasBank;
  bool? isProducing;
  String? digitalCertificateDeadline;
  int? cityId;
  bool isNationalSimpleOptant = true;

  Empresa.fromJson(Map<String, dynamic> json) {
    id = json['id'].toString();
    hasBank = json['omieCash'].toString().isNotEmpty;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    personKind = json['personKind'];
    name = json['name'];
    commercialName = json['commercialName'];
    documentNumber = json['documentNumber'];
    municipalRegistration = json['municipalRegistration'];
    stateRegistration = json['stateRegistration'];
    email = json['email'];
    phone = json['phone'];
    cep = json['cep'];
    uf = json['uf'];
    street = json['street'];
    number = json['number'];
    neighborhood = json['neighborhood'];
    complement = json['complement'];
    city = json['city'];
    cityId = json['cityId'];
    municipalIbgeCode = json['municipalIbgeCode'];
    enterpriseDocument = json['enterpriseDocument'];
    opening = json['opening'];
    isProducing = json['isProducing'];
    isNationalSimpleOptant = json['isNationalSimpleOptant'] ?? true;
    digitalCertificateDeadline = json['digitalCertificateDeadline'];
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
      'email': email,
      'phone': phone,
      'cep': cep,
      'uf': uf,
      'street': street,
      'number': number,
      'neighborhood': neighborhood,
      'complement': complement,
      'city': city,
      'cityId': cityId,
      'municipalIbgeCode': municipalIbgeCode,
      'natureza_operacao': 1,
      'enterpriseDocument': enterpriseDocument,
      'opening': opening,
      'digitalCertificateDeadline': digitalCertificateDeadline,
    };
  }

  void importCNPJResult(CNPJInfo info) {
    name = info.nome;
    commercialName = info.fantasia;
  }

  void importCEPResult(CEPInfo info) {
    municipalIbgeCode = info.codigoIbge;
    neighborhood = info.bairro;
    city = info.nomeLocalidade;
    street = info.nomeLogradouro;
    uf = info.uf;
    cep = info.cep;
  }
}
