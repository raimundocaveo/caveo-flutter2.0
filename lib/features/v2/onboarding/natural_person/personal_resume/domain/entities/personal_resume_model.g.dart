// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personal_resume_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PersonalResumeModelSuccessImpl _$$PersonalResumeModelSuccessImplFromJson(
        Map<String, dynamic> json) =>
    _$PersonalResumeModelSuccessImpl(
      name: json['name'] as String,
      personalResumeModelDocuments: PersonalResumeModelDocuments.fromJson(
          json['personalResumeModelDocuments'] as Map<String, dynamic>),
      personalResumeModelComplementaryData:
          PersonalResumeModelComplementaryData.fromJson(
              json['personalResumeModelComplementaryData']
                  as Map<String, dynamic>),
      personalInformationProfessionalStatus:
          PersonalInformationProfessionalStatus.fromJson(
              json['personalInformationProfessionalStatus']
                  as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PersonalResumeModelSuccessImplToJson(
        _$PersonalResumeModelSuccessImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'personalResumeModelDocuments': instance.personalResumeModelDocuments,
      'personalResumeModelComplementaryData':
          instance.personalResumeModelComplementaryData,
      'personalInformationProfessionalStatus':
          instance.personalInformationProfessionalStatus,
    };

_$PersonalResumeModelDocumentsSuccessImpl
    _$$PersonalResumeModelDocumentsSuccessImplFromJson(
            Map<String, dynamic> json) =>
        _$PersonalResumeModelDocumentsSuccessImpl(
          rg: json['rg'] as String?,
          cpf: json['cpf'] as String?,
        );

Map<String, dynamic> _$$PersonalResumeModelDocumentsSuccessImplToJson(
        _$PersonalResumeModelDocumentsSuccessImpl instance) =>
    <String, dynamic>{
      'rg': instance.rg,
      'cpf': instance.cpf,
    };

_$PersonalResumeModelComplementaryDataSuccessImpl
    _$$PersonalResumeModelComplementaryDataSuccessImplFromJson(
            Map<String, dynamic> json) =>
        _$PersonalResumeModelComplementaryDataSuccessImpl(
          birthOfDate: json['birthOfDate'] as String?,
          maritalStatus: $enumDecodeNullable(
              _$MaritalStatusEnumMap, json['maritalStatus']),
          montherName: json['montherName'] as String?,
          marriedStatus: $enumDecodeNullable(
              _$MarriedStatusTypeEnumMap, json['marriedStatus']),
          address: json['address'] == null
              ? null
              : PersonalResumeModelAddress.fromJson(
                  json['address'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$PersonalResumeModelComplementaryDataSuccessImplToJson(
        _$PersonalResumeModelComplementaryDataSuccessImpl instance) =>
    <String, dynamic>{
      'birthOfDate': instance.birthOfDate,
      'maritalStatus': _$MaritalStatusEnumMap[instance.maritalStatus],
      'montherName': instance.montherName,
      'marriedStatus': _$MarriedStatusTypeEnumMap[instance.marriedStatus],
      'address': instance.address,
    };

const _$MaritalStatusEnumMap = {
  MaritalStatus.single: 'single',
  MaritalStatus.married: 'married',
  MaritalStatus.divorced: 'divorced',
  MaritalStatus.separated: 'separated',
  MaritalStatus.widowed: 'widowed',
};

const _$MarriedStatusTypeEnumMap = {
  MarriedStatusType.partialCommunityOfProperty: 'partialCommunityOfProperty',
  MarriedStatusType.universalCommunityOfProperty:
      'universalCommunityOfProperty',
  MarriedStatusType.totalSeparationOfProperty: 'totalSeparationOfProperty',
};

_$PersonalResumeModelAddressSuccessImpl
    _$$PersonalResumeModelAddressSuccessImplFromJson(
            Map<String, dynamic> json) =>
        _$PersonalResumeModelAddressSuccessImpl(
          city: json['city'] as String?,
          state: json['state'] as String?,
        );

Map<String, dynamic> _$$PersonalResumeModelAddressSuccessImplToJson(
        _$PersonalResumeModelAddressSuccessImpl instance) =>
    <String, dynamic>{
      'city': instance.city,
      'state': instance.state,
    };

_$PersonalInformationProfessionalStatusSuccessImpl
    _$$PersonalInformationProfessionalStatusSuccessImplFromJson(
            Map<String, dynamic> json) =>
        _$PersonalInformationProfessionalStatusSuccessImpl(
          isPublicServant: json['isPublicServant'] as bool,
          hasMEI: json['hasMEI'] as bool,
          isPartner: json['isPartner'] as bool,
        );

Map<String, dynamic> _$$PersonalInformationProfessionalStatusSuccessImplToJson(
        _$PersonalInformationProfessionalStatusSuccessImpl instance) =>
    <String, dynamic>{
      'isPublicServant': instance.isPublicServant,
      'hasMEI': instance.hasMEI,
      'isPartner': instance.isPartner,
    };
