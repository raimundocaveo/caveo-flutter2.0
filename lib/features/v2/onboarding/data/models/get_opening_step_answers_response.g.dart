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
      name: json['name'] as String,
    );

Map<String, dynamic> _$$PersonalInformationSuccessImplToJson(
        _$PersonalInformationSuccessImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
    };

_$EnterpriseInformationSuccessImpl _$$EnterpriseInformationSuccessImplFromJson(
        Map<String, dynamic> json) =>
    _$EnterpriseInformationSuccessImpl(
      openingAddressState: json['openingAddressState'] as String,
    );

Map<String, dynamic> _$$EnterpriseInformationSuccessImplToJson(
        _$EnterpriseInformationSuccessImpl instance) =>
    <String, dynamic>{
      'openingAddressState': instance.openingAddressState,
    };
