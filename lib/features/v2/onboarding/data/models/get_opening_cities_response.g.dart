// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_opening_cities_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetOpeningCitiesResponseImpl _$$GetOpeningCitiesResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$GetOpeningCitiesResponseImpl(
      cities: (json['cities'] as List<dynamic>)
          .map((e) => OpeningCity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GetOpeningCitiesResponseImplToJson(
        _$GetOpeningCitiesResponseImpl instance) =>
    <String, dynamic>{
      'cities': instance.cities,
    };

_$OpeningCityImpl _$$OpeningCityImplFromJson(Map<String, dynamic> json) =>
    _$OpeningCityImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      isSupported: json['isSupported'] as bool,
      state: OpeningState.fromJson(json['state'] as Map<String, dynamic>),
      addressType:
          $enumDecodeNullable(_$PropertyTypeEnumMap, json['addressType']),
    );

Map<String, dynamic> _$$OpeningCityImplToJson(_$OpeningCityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'isSupported': instance.isSupported,
      'state': instance.state,
      'addressType': _$PropertyTypeEnumMap[instance.addressType],
    };

const _$PropertyTypeEnumMap = {
  PropertyType.physicalAddress: 'PHYSICAL_ADDRESS',
  PropertyType.coworking: 'COWORKING',
  PropertyType.both: 'BOTH',
};

_$CapitalCityImpl _$$CapitalCityImplFromJson(Map<String, dynamic> json) =>
    _$CapitalCityImpl(
      name: json['name'] as String,
    );

Map<String, dynamic> _$$CapitalCityImplToJson(_$CapitalCityImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
    };

_$OpeningStateImpl _$$OpeningStateImplFromJson(Map<String, dynamic> json) =>
    _$OpeningStateImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      isoCode: json['isoCode'] as String,
      isSupported: json['isSupported'] as bool,
      capitalCity:
          CapitalCity.fromJson(json['capitalCity'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$OpeningStateImplToJson(_$OpeningStateImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'isoCode': instance.isoCode,
      'isSupported': instance.isSupported,
      'capitalCity': instance.capitalCity,
    };
