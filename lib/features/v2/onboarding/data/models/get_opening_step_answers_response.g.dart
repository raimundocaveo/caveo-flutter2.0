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
      personalInformationDocuments: PersonalInformationDocuments.fromJson(
          json['personalInformationDocuments'] as Map<String, dynamic>),
      personalInformationComplementaryData:
          PersonalInformationComplementaryData.fromJson(
              json['personalInformationComplementaryData']
                  as Map<String, dynamic>),
      persinalInformationProfessionalStatus:
          PersinalInformationProfessionalStatus.fromJson(
              json['persinalInformationProfessionalStatus']
                  as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PersonalInformationSuccessImplToJson(
        _$PersonalInformationSuccessImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'personalInformationDocuments': instance.personalInformationDocuments,
      'personalInformationComplementaryData':
          instance.personalInformationComplementaryData,
      'persinalInformationProfessionalStatus':
          instance.persinalInformationProfessionalStatus,
    };

_$PersonalInformationDocumentsSuccessImpl
    _$$PersonalInformationDocumentsSuccessImplFromJson(
            Map<String, dynamic> json) =>
        _$PersonalInformationDocumentsSuccessImpl(
          rg: json['rg'] as String?,
          cpf: json['cpf'] as String?,
        );

Map<String, dynamic> _$$PersonalInformationDocumentsSuccessImplToJson(
        _$PersonalInformationDocumentsSuccessImpl instance) =>
    <String, dynamic>{
      'rg': instance.rg,
      'cpf': instance.cpf,
    };

_$PersonalInformationComplementaryDataSuccessImpl
    _$$PersonalInformationComplementaryDataSuccessImplFromJson(
            Map<String, dynamic> json) =>
        _$PersonalInformationComplementaryDataSuccessImpl(
          birthData: json['birthData'] as String?,
          maritalStatus: json['maritalStatus'] as String?,
          montherName: json['montherName'] as String?,
          address: json['address'] == null
              ? null
              : PersonalInformationAddress.fromJson(
                  json['address'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$PersonalInformationComplementaryDataSuccessImplToJson(
        _$PersonalInformationComplementaryDataSuccessImpl instance) =>
    <String, dynamic>{
      'birthData': instance.birthData,
      'maritalStatus': instance.maritalStatus,
      'montherName': instance.montherName,
      'address': instance.address,
    };

_$PersonalInformationAddressSuccessImpl
    _$$PersonalInformationAddressSuccessImplFromJson(
            Map<String, dynamic> json) =>
        _$PersonalInformationAddressSuccessImpl(
          city: json['city'] as String?,
          state: json['state'] as String?,
        );

Map<String, dynamic> _$$PersonalInformationAddressSuccessImplToJson(
        _$PersonalInformationAddressSuccessImpl instance) =>
    <String, dynamic>{
      'city': instance.city,
      'state': instance.state,
    };

_$PersinalInformationProfessionalStatusSuccessImpl
    _$$PersinalInformationProfessionalStatusSuccessImplFromJson(
            Map<String, dynamic> json) =>
        _$PersinalInformationProfessionalStatusSuccessImpl(
          isPublicServant: json['isPublicServant'] as bool,
          hasMEI: json['hasMEI'] as bool,
          isPartner: json['isPartner'] as bool,
        );

Map<String, dynamic> _$$PersinalInformationProfessionalStatusSuccessImplToJson(
        _$PersinalInformationProfessionalStatusSuccessImpl instance) =>
    <String, dynamic>{
      'isPublicServant': instance.isPublicServant,
      'hasMEI': instance.hasMEI,
      'isPartner': instance.isPartner,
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
