// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_digital_certificate_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ScheduleDigitalCertificateRequestImpl
    _$$ScheduleDigitalCertificateRequestImplFromJson(
            Map<String, dynamic> json) =>
        _$ScheduleDigitalCertificateRequestImpl(
          type: $enumDecode(
              _$DigitalCertificateScheduleTypeEnumMap, json['type']),
          digitalCertificateType: $enumDecode(
              _$DigitalCertificateTypeEnumMap, json['digitalCertificateType']),
          date: DateTime.parse(json['date'] as String),
          time: DateTime.parse(json['time'] as String),
          placeId: (json['placeId'] as num?)?.toInt(),
        );

Map<String, dynamic> _$$ScheduleDigitalCertificateRequestImplToJson(
        _$ScheduleDigitalCertificateRequestImpl instance) =>
    <String, dynamic>{
      'type': _$DigitalCertificateScheduleTypeEnumMap[instance.type]!,
      'digitalCertificateType':
          _$DigitalCertificateTypeEnumMap[instance.digitalCertificateType]!,
      'date': instance.date.toIso8601String(),
      'time': instance.time.toIso8601String(),
      'placeId': instance.placeId,
    };

const _$DigitalCertificateScheduleTypeEnumMap = {
  DigitalCertificateScheduleType.inPerson: 'IN_PERSON',
  DigitalCertificateScheduleType.onlineSchedule: 'ONLINE_SCHEDULE',
  DigitalCertificateScheduleType.onlineQueue: 'ONLINE_QUEUE',
};

const _$DigitalCertificateTypeEnumMap = {
  DigitalCertificateType.personal: 'PERSONAL',
  DigitalCertificateType.legalPerson: 'LEGAL_PERSON',
};
