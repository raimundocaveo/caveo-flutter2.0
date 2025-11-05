// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_answers_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SaveAnswersRequest _$SaveAnswersRequestFromJson(Map<String, dynamic> json) =>
    _SaveAnswersRequest(
      personalInformation: json['personalInformation'] == null
          ? null
          : PersonalInformation.fromJson(
              json['personalInformation'] as Map<String, dynamic>,
            ),
      enterpriseInformation: json['enterpriseInformation'] == null
          ? null
          : EnterpriseInformation.fromJson(
              json['enterpriseInformation'] as Map<String, dynamic>,
            ),
      faceRecognition: json['faceRecognition'] == null
          ? null
          : FaceRecon.fromJson(json['faceRecognition'] as Map<String, dynamic>),
      currentStep: $enumDecode(_$OpeningStepEnumMap, json['currentStep']),
    );

Map<String, dynamic> _$SaveAnswersRequestToJson(_SaveAnswersRequest instance) =>
    <String, dynamic>{
      'personalInformation': instance.personalInformation,
      'enterpriseInformation': instance.enterpriseInformation,
      'faceRecognition': instance.faceRecognition,
      'currentStep': _$OpeningStepEnumMap[instance.currentStep]!,
    };

const _$OpeningStepEnumMap = {
  OpeningStep.userDocumentsCollecting: 'userDocumentsCollecting',
  OpeningStep.userFaceRecognition: 'userFaceRecognition',
  OpeningStep.companyDocumentsCollecting: 'companyDocumentsCollecting',
  OpeningStep.digitalCertificateNaturalPerson:
      'digitalCertificateNaturalPerson',
  OpeningStep.digitalCertificateNaturalPersonIssued:
      'digitalCertificateNaturalPersonIssued',
  OpeningStep.onboardingFinished: 'onboardingFinished',
};

_FaceRecon _$FaceReconFromJson(Map<String, dynamic> json) => _FaceRecon(
  key: json['key'] as String,
  sessionId: json['sessionId'] as String,
);

Map<String, dynamic> _$FaceReconToJson(_FaceRecon instance) =>
    <String, dynamic>{'key': instance.key, 'sessionId': instance.sessionId};

_PersonalInformation _$PersonalInformationFromJson(Map<String, dynamic> json) =>
    _PersonalInformation(
      rg: json['rg'] as String,
      cpf: json['cpf'] as String,
      birthDate: json['birthDate'] as String,
      maritalStatus: json['maritalStatus'] as String,
      motherName: json['motherName'] as String,
      placeOfBirth: json['placeOfBirth'] as String,
      isPublicServant: json['isPublicServant'] as bool,
      hasMei: json['hasMei'] as bool,
      isPartner: json['isPartner'] as bool,
      matrimonialRegime: json['matrimonialRegime'] as String?,
    );

Map<String, dynamic> _$PersonalInformationToJson(
  _PersonalInformation instance,
) => <String, dynamic>{
  'rg': instance.rg,
  'cpf': instance.cpf,
  'birthDate': instance.birthDate,
  'maritalStatus': instance.maritalStatus,
  'motherName': instance.motherName,
  'placeOfBirth': instance.placeOfBirth,
  'isPublicServant': instance.isPublicServant,
  'hasMei': instance.hasMei,
  'isPartner': instance.isPartner,
  'matrimonialRegime': instance.matrimonialRegime,
};

_PlaceOfBirth _$PlaceOfBirthFromJson(Map<String, dynamic> json) =>
    _PlaceOfBirth(
      state: json['state'] as String,
      city: json['city'] as String,
      cityId: (json['cityId'] as num).toInt(),
    );

Map<String, dynamic> _$PlaceOfBirthToJson(_PlaceOfBirth instance) =>
    <String, dynamic>{
      'state': instance.state,
      'city': instance.city,
      'cityId': instance.cityId,
    };

_EnterpriseInformation _$EnterpriseInformationFromJson(
  Map<String, dynamic> json,
) => _EnterpriseInformation(
  iptuFile: json['iptuFile'] as String?,
  rentalContractFile: json['rentalContractFile'] as String?,
  address: Address.fromJson(json['address'] as Map<String, dynamic>),
  isVirtualOfficeOptant: json['isVirtualOfficeOptant'] as bool,
  hasOtherPartners: json['hasOtherPartners'] as bool,
  tradingName: json['tradingName'] as String,
);

Map<String, dynamic> _$EnterpriseInformationToJson(
  _EnterpriseInformation instance,
) => <String, dynamic>{
  'iptuFile': instance.iptuFile,
  'rentalContractFile': instance.rentalContractFile,
  'address': instance.address,
  'isVirtualOfficeOptant': instance.isVirtualOfficeOptant,
  'hasOtherPartners': instance.hasOtherPartners,
  'tradingName': instance.tradingName,
};

_Address _$AddressFromJson(Map<String, dynamic> json) => _Address(
  city: json['city'] as String?,
  state: json['state'] as String?,
  street: json['street'] as String?,
  number: json['number'] as String?,
  neighborhood: json['neighborhood'] as String?,
  complement: json['complement'] as String?,
  zipCode: json['zipCode'] as String?,
  addressType: $enumDecodeNullable(
    _$EnterprisePropertyTypeEnumMap,
    json['addressType'],
  ),
);

Map<String, dynamic> _$AddressToJson(_Address instance) => <String, dynamic>{
  'city': instance.city,
  'state': instance.state,
  'street': instance.street,
  'number': instance.number,
  'neighborhood': instance.neighborhood,
  'complement': instance.complement,
  'zipCode': instance.zipCode,
  'addressType': _$EnterprisePropertyTypeEnumMap[instance.addressType],
};

const _$EnterprisePropertyTypeEnumMap = {
  EnterprisePropertyType.commercial: 'COMMERCIAL',
  EnterprisePropertyType.virtualOffice: 'VIRTUAL_OFFICE',
  EnterprisePropertyType.residential: 'RESIDENTIAL',
};
