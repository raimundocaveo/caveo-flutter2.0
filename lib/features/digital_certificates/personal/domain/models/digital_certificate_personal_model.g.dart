// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'digital_certificate_personal_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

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
              : DigitalCertificatePlace.fromJson(
                  json['place'] as Map<String, dynamic>),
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
