// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_opening_cities_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GetOpeningCitiesResponse _$GetOpeningCitiesResponseFromJson(
  Map<String, dynamic> json,
) => _GetOpeningCitiesResponse(
  cities: (json['cities'] as List<dynamic>)
      .map((e) => OpeningCity.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetOpeningCitiesResponseToJson(
  _GetOpeningCitiesResponse instance,
) => <String, dynamic>{'cities': instance.cities};

_OpeningCity _$OpeningCityFromJson(Map<String, dynamic> json) => _OpeningCity(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  isSupported: json['isSupported'] as bool,
  state: OpeningState.fromJson(json['state'] as Map<String, dynamic>),
  addressType: $enumDecodeNullable(_$PropertyTypeEnumMap, json['addressType']),
);

Map<String, dynamic> _$OpeningCityToJson(_OpeningCity instance) =>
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

_CapitalCity _$CapitalCityFromJson(Map<String, dynamic> json) =>
    _CapitalCity(name: json['name'] as String);

Map<String, dynamic> _$CapitalCityToJson(_CapitalCity instance) =>
    <String, dynamic>{'name': instance.name};

_PriorityCity _$PriorityCityFromJson(Map<String, dynamic> json) =>
    _PriorityCity(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$PriorityCityToJson(_PriorityCity instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_OpeningState _$OpeningStateFromJson(Map<String, dynamic> json) =>
    _OpeningState(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      uf: json['uf'] as String,
      isoCode: json['isoCode'] as String,
      isSupported: json['isSupported'] as bool,
      capitalCity: CapitalCity.fromJson(
        json['capitalCity'] as Map<String, dynamic>,
      ),
      priorityCity: json['priorityCity'] == null
          ? null
          : PriorityCity.fromJson(json['priorityCity'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OpeningStateToJson(_OpeningState instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'uf': instance.uf,
      'isoCode': instance.isoCode,
      'isSupported': instance.isSupported,
      'capitalCity': instance.capitalCity,
      'priorityCity': instance.priorityCity,
    };
