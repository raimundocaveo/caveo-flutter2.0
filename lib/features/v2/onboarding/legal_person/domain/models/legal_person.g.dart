// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'legal_person.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LegalPersonImpl _$$LegalPersonImplFromJson(Map<String, dynamic> json) =>
    _$LegalPersonImpl(
      enterpriseOpeningAddress: EnterpriseAddress.fromJson(
          json['enterpriseOpeningAddress'] as Map<String, dynamic>),
      enterpriseAddressType: $enumDecode(
          _$EnterpriseAddressTypeEnumMap, json['enterpriseAddressType']),
      enterpriseTradingName: json['enterpriseTradingName'] as String,
      enterpriseLegalName: json['enterpriseLegalName'] as String,
      hasOtherPartners: json['hasOtherPartners'] as bool,
    );

Map<String, dynamic> _$$LegalPersonImplToJson(_$LegalPersonImpl instance) =>
    <String, dynamic>{
      'enterpriseOpeningAddress': instance.enterpriseOpeningAddress,
      'enterpriseAddressType':
          _$EnterpriseAddressTypeEnumMap[instance.enterpriseAddressType]!,
      'enterpriseTradingName': instance.enterpriseTradingName,
      'enterpriseLegalName': instance.enterpriseLegalName,
      'hasOtherPartners': instance.hasOtherPartners,
    };

const _$EnterpriseAddressTypeEnumMap = {
  EnterpriseAddressType.virtualCaveo: 'virtualCaveo',
  EnterpriseAddressType.physical: 'physical',
};

_$EnterpriseAddressImpl _$$EnterpriseAddressImplFromJson(
        Map<String, dynamic> json) =>
    _$EnterpriseAddressImpl(
      street: json['street'] as String,
      number: json['number'] as String,
      neighborhood: json['neighborhood'] as String,
      city: json['city'] as String,
      state: json['state'] as String,
      zipCode: json['zipCode'] as String,
    );

Map<String, dynamic> _$$EnterpriseAddressImplToJson(
        _$EnterpriseAddressImpl instance) =>
    <String, dynamic>{
      'street': instance.street,
      'number': instance.number,
      'neighborhood': instance.neighborhood,
      'city': instance.city,
      'state': instance.state,
      'zipCode': instance.zipCode,
    };
