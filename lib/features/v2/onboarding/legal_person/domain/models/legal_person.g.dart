// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'legal_person.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LegalPerson _$LegalPersonFromJson(Map<String, dynamic> json) => _LegalPerson(
  enterpriseOpeningAddress: EnterpriseAddress.fromJson(
    json['enterpriseOpeningAddress'] as Map<String, dynamic>,
  ),
  enterpriseAddressType: $enumDecode(
    _$EnterpriseAddressTypeEnumMap,
    json['enterpriseAddressType'],
  ),
  enterprisePropertyType: $enumDecode(
    _$EnterprisePropertyTypeEnumMap,
    json['enterprisePropertyType'],
  ),
  enterpriseTradingName: json['enterpriseTradingName'] as String,
  enterpriseLegalName: json['enterpriseLegalName'] as String,
  hasOtherPartners: json['hasOtherPartners'] as bool,
  hasAcceptedVirtualAddressCaveo:
      json['hasAcceptedVirtualAddressCaveo'] as bool,
  iptuFile: json['iptuFile'] as String,
  rentalContractFile: json['rentalContractFile'] as String,
);

Map<String, dynamic> _$LegalPersonToJson(_LegalPerson instance) =>
    <String, dynamic>{
      'enterpriseOpeningAddress': instance.enterpriseOpeningAddress,
      'enterpriseAddressType':
          _$EnterpriseAddressTypeEnumMap[instance.enterpriseAddressType]!,
      'enterprisePropertyType':
          _$EnterprisePropertyTypeEnumMap[instance.enterprisePropertyType]!,
      'enterpriseTradingName': instance.enterpriseTradingName,
      'enterpriseLegalName': instance.enterpriseLegalName,
      'hasOtherPartners': instance.hasOtherPartners,
      'hasAcceptedVirtualAddressCaveo': instance.hasAcceptedVirtualAddressCaveo,
      'iptuFile': instance.iptuFile,
      'rentalContractFile': instance.rentalContractFile,
    };

const _$EnterpriseAddressTypeEnumMap = {
  EnterpriseAddressType.virtualCaveo: 'virtualCaveo',
  EnterpriseAddressType.physical: 'physical',
};

const _$EnterprisePropertyTypeEnumMap = {
  EnterprisePropertyType.commercial: 'COMMERCIAL',
  EnterprisePropertyType.virtualOffice: 'VIRTUAL_OFFICE',
  EnterprisePropertyType.residential: 'RESIDENTIAL',
};

_EnterpriseAddress _$EnterpriseAddressFromJson(Map<String, dynamic> json) =>
    _EnterpriseAddress(
      addressType: $enumDecode(
        _$EnterprisePropertyTypeEnumMap,
        json['addressType'],
      ),
      isResidentialAvailable: json['isResidentialAvailable'] as bool,
      street: json['street'] as String?,
      number: json['number'] as String?,
      neighborhood: json['neighborhood'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      zipCode: json['zipCode'] as String?,
      complement: json['complement'] as String?,
    );

Map<String, dynamic> _$EnterpriseAddressToJson(_EnterpriseAddress instance) =>
    <String, dynamic>{
      'addressType': _$EnterprisePropertyTypeEnumMap[instance.addressType]!,
      'isResidentialAvailable': instance.isResidentialAvailable,
      'street': instance.street,
      'number': instance.number,
      'neighborhood': instance.neighborhood,
      'city': instance.city,
      'state': instance.state,
      'zipCode': instance.zipCode,
      'complement': instance.complement,
    };
