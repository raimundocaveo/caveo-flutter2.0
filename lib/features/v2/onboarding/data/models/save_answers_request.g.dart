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
    );

Map<String, dynamic> _$$SaveAnswersRequestImplToJson(
        _$SaveAnswersRequestImpl instance) =>
    <String, dynamic>{
      'personal-information': instance.personalInformation,
      'enterprise-information': instance.enterpriseInformation,
    };

_$PersonalInformationImpl _$$PersonalInformationImplFromJson(
        Map<String, dynamic> json) =>
    _$PersonalInformationImpl(
      rg: json['rg'] as String,
      cpf: json['cpf'] as String,
      birthDate: json['birthDate'] as String,
      maritalStatus: json['maritalStatus'] as String,
      motherName: json['motherName'] as String,
      address: PlaceOfBirth.fromJson(json['address'] as Map<String, dynamic>),
      isPublicServant: json['isPublicServant'] as bool,
      hasMei: json['hasMei'] as bool,
      isPartner: json['isPartner'] as bool,
      isVirtualOfficeOptant: json['isVirtualOfficeOptant'] as bool,
    );

Map<String, dynamic> _$$PersonalInformationImplToJson(
        _$PersonalInformationImpl instance) =>
    <String, dynamic>{
      'rg': instance.rg,
      'cpf': instance.cpf,
      'birthDate': instance.birthDate,
      'maritalStatus': instance.maritalStatus,
      'motherName': instance.motherName,
      'address': instance.address,
      'isPublicServant': instance.isPublicServant,
      'hasMei': instance.hasMei,
      'isPartner': instance.isPartner,
      'isVirtualOfficeOptant': instance.isVirtualOfficeOptant,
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
      address: Address.fromJson(json['address'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$EnterpriseInformationImplToJson(
        _$EnterpriseInformationImpl instance) =>
    <String, dynamic>{
      'address': instance.address,
    };

_$AddressImpl _$$AddressImplFromJson(Map<String, dynamic> json) =>
    _$AddressImpl(
      city: json['city'] as String,
      state: json['state'] as String,
      street: json['street'] as String,
      number: json['number'] as String,
      neighborhood: json['neighborhood'] as String,
      complement: json['complement'] as String?,
      zipCode: json['zipCode'] as String,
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
    };
