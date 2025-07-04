// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'digital_certificate_personal_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlaceImpl _$$PlaceImplFromJson(Map<String, dynamic> json) => _$PlaceImpl(
      id: (json['id'] as num).toInt(),
      address: json['address'] as String,
      distance: json['distance'] as String,
    );

Map<String, dynamic> _$$PlaceImplToJson(_$PlaceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'address': instance.address,
      'distance': instance.distance,
    };

_$DigitalCertificatePersonalModelImpl
    _$$DigitalCertificatePersonalModelImplFromJson(Map<String, dynamic> json) =>
        _$DigitalCertificatePersonalModelImpl(
          scheduleType: $enumDecode(
              _$DigitalCertificateScheduleTypeEnumMap, json['scheduleType']),
          date: json['date'] == null
              ? null
              : DateTime.parse(json['date'] as String),
          time: json['time'] == null
              ? null
              : DateTime.parse(json['time'] as String),
          place: json['place'] == null
              ? null
              : Place.fromJson(json['place'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$$DigitalCertificatePersonalModelImplToJson(
        _$DigitalCertificatePersonalModelImpl instance) =>
    <String, dynamic>{
      'scheduleType':
          _$DigitalCertificateScheduleTypeEnumMap[instance.scheduleType]!,
      'date': instance.date?.toIso8601String(),
      'time': instance.time?.toIso8601String(),
      'place': instance.place,
    };

const _$DigitalCertificateScheduleTypeEnumMap = {
  DigitalCertificateScheduleType.inPerson: 'IN_PERSON',
  DigitalCertificateScheduleType.onlineSchedule: 'ONLINE_SCHEDULE',
  DigitalCertificateScheduleType.onlineQueue: 'ONLINE_QUEUE',
};
