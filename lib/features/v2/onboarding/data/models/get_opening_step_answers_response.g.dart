// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_opening_step_answers_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetOpeningStepAnswersResponseSuccessImpl
    _$$GetOpeningStepAnswersResponseSuccessImplFromJson(
            Map<String, dynamic> json) =>
        _$GetOpeningStepAnswersResponseSuccessImpl(
          personalInformation: PersonalInformation.fromJson(
              json['personalInformation'] as Map<String, dynamic>),
          enterpriseInformation: EnterpriseInformation.fromJson(
              json['enterpriseInformation'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$GetOpeningStepAnswersResponseSuccessImplToJson(
        _$GetOpeningStepAnswersResponseSuccessImpl instance) =>
    <String, dynamic>{
      'personalInformation': instance.personalInformation,
      'enterpriseInformation': instance.enterpriseInformation,
    };

_$PersonalInformationSuccessImpl _$$PersonalInformationSuccessImplFromJson(
        Map<String, dynamic> json) =>
    _$PersonalInformationSuccessImpl(
      rg: json['rg'] as String?,
      cpf: json['cpf'] as String?,
      birthDate: json['birthDate'] as String?,
      maritalStatus: json['maritalStatus'] as String?,
      motherName: json['motherName'] as String?,
      placeOfBirth: json['placeOfBirth'] as String?,
      isPublicServant: json['isPublicServant'] as bool,
      hasMei: json['hasMei'] as bool,
      isPartner: json['isPartner'] as bool,
    );

Map<String, dynamic> _$$PersonalInformationSuccessImplToJson(
        _$PersonalInformationSuccessImpl instance) =>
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
    };

_$PersonalInformationAddressSuccessImpl
    _$$PersonalInformationAddressSuccessImplFromJson(
            Map<String, dynamic> json) =>
        _$PersonalInformationAddressSuccessImpl(
          state: json['state'] as String?,
          city: json['city'] as String?,
        );

Map<String, dynamic> _$$PersonalInformationAddressSuccessImplToJson(
        _$PersonalInformationAddressSuccessImpl instance) =>
    <String, dynamic>{
      'state': instance.state,
      'city': instance.city,
    };

_$EnterpriseInformationSuccessImpl _$$EnterpriseInformationSuccessImplFromJson(
        Map<String, dynamic> json) =>
    _$EnterpriseInformationSuccessImpl(
      address: json['address'] == null
          ? null
          : EnterpriseAddress.fromJson(json['address'] as Map<String, dynamic>),
      isVirtualOfficeOptant: json['isVirtualOfficeOptant'] as bool,
      iptuFile: json['iptuFile'] as String?,
      rentalContractFile: json['rentalContractFile'] as String?,
    );

Map<String, dynamic> _$$EnterpriseInformationSuccessImplToJson(
        _$EnterpriseInformationSuccessImpl instance) =>
    <String, dynamic>{
      'address': instance.address,
      'isVirtualOfficeOptant': instance.isVirtualOfficeOptant,
      'iptuFile': instance.iptuFile,
      'rentalContractFile': instance.rentalContractFile,
    };

_$EnterpriseAddressImpl _$$EnterpriseAddressImplFromJson(
        Map<String, dynamic> json) =>
    _$EnterpriseAddressImpl(
      addressType: $enumDecodeNullable(
          _$EnterprisePropertyTypeEnumMap, json['addressType']),
      street: json['street'] as String?,
      number: json['number'] as String?,
      neighborhood: json['neighborhood'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      zipCode: json['zipCode'] as String?,
      complement: json['complement'] as String?,
    );

Map<String, dynamic> _$$EnterpriseAddressImplToJson(
        _$EnterpriseAddressImpl instance) =>
    <String, dynamic>{
      'addressType': _$EnterprisePropertyTypeEnumMap[instance.addressType],
      'street': instance.street,
      'number': instance.number,
      'neighborhood': instance.neighborhood,
      'city': instance.city,
      'state': instance.state,
      'zipCode': instance.zipCode,
      'complement': instance.complement,
    };

const _$EnterprisePropertyTypeEnumMap = {
  EnterprisePropertyType.commercial: 'COMMERCIAL',
  EnterprisePropertyType.virtualOffice: 'VIRTUAL_OFFICE',
  EnterprisePropertyType.residential: 'RESIDENTIAL',
};
