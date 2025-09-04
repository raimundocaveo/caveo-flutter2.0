// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_answers_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SaveAnswersRequestImpl _$$SaveAnswersRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$SaveAnswersRequestImpl(
      personalInformation: json['personal-information'] == null
          ? null
          : PersonalInformation.fromJson(
              json['personal-information'] as Map<String, dynamic>),
      enterpriseInformation: json['enterprise-information'] == null
          ? null
          : EnterpriseInformation.fromJson(
              json['enterprise-information'] as Map<String, dynamic>),
      faceRecognition: json['face-recognition'] == null
          ? null
          : FaceRecon.fromJson(
              json['face-recognition'] as Map<String, dynamic>),
      currentStep: $enumDecode(_$OpeningStepEnumMap, json['currentStep']),
    );

Map<String, dynamic> _$$SaveAnswersRequestImplToJson(
        _$SaveAnswersRequestImpl instance) =>
    <String, dynamic>{
      'personal-information': instance.personalInformation,
      'enterprise-information': instance.enterpriseInformation,
      'face-recognition': instance.faceRecognition,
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

_$FaceReconImpl _$$FaceReconImplFromJson(Map<String, dynamic> json) =>
    _$FaceReconImpl(
      key: json['key'] as String,
      sessionId: json['sessionId'] as String,
    );

Map<String, dynamic> _$$FaceReconImplToJson(_$FaceReconImpl instance) =>
    <String, dynamic>{
      'key': instance.key,
      'sessionId': instance.sessionId,
    };

_$PersonalInformationImpl _$$PersonalInformationImplFromJson(
        Map<String, dynamic> json) =>
    _$PersonalInformationImpl(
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

Map<String, dynamic> _$$PersonalInformationImplToJson(
        _$PersonalInformationImpl instance) =>
    <String, dynamic>{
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

_$PlaceOfBirthImpl _$$PlaceOfBirthImplFromJson(Map<String, dynamic> json) =>
    _$PlaceOfBirthImpl(
      state: json['state'] as String,
      city: json['city'] as String,
      cityId: (json['cityId'] as num).toInt(),
    );

Map<String, dynamic> _$$PlaceOfBirthImplToJson(_$PlaceOfBirthImpl instance) =>
    <String, dynamic>{
      'state': instance.state,
      'city': instance.city,
      'cityId': instance.cityId,
    };

_$EnterpriseInformationImpl _$$EnterpriseInformationImplFromJson(
        Map<String, dynamic> json) =>
    _$EnterpriseInformationImpl(
      iptuFile: json['iptuFile'] as String?,
      rentalContractFile: json['rentalContractFile'] as String?,
      address: Address.fromJson(json['address'] as Map<String, dynamic>),
      isVirtualOfficeOptant: json['isVirtualOfficeOptant'] as bool,
      hasOtherPartners: json['hasOtherPartners'] as bool,
      tradingName: json['tradingName'] as String,
    );

Map<String, dynamic> _$$EnterpriseInformationImplToJson(
        _$EnterpriseInformationImpl instance) =>
    <String, dynamic>{
      'iptuFile': instance.iptuFile,
      'rentalContractFile': instance.rentalContractFile,
      'address': instance.address,
      'isVirtualOfficeOptant': instance.isVirtualOfficeOptant,
      'hasOtherPartners': instance.hasOtherPartners,
      'tradingName': instance.tradingName,
    };

_$AddressImpl _$$AddressImplFromJson(Map<String, dynamic> json) =>
    _$AddressImpl(
      city: json['city'] as String?,
      state: json['state'] as String?,
      street: json['street'] as String?,
      number: json['number'] as String?,
      neighborhood: json['neighborhood'] as String?,
      complement: json['complement'] as String?,
      zipCode: json['zipCode'] as String?,
      addressType: $enumDecodeNullable(
          _$EnterprisePropertyTypeEnumMap, json['addressType']),
    );

Map<String, dynamic> _$$AddressImplToJson(_$AddressImpl instance) =>
    <String, dynamic>{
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
