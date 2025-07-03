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
        );

Map<String, dynamic> _$$DigitalCertificatePersonalModelImplToJson(
        _$DigitalCertificatePersonalModelImpl instance) =>
    <String, dynamic>{
      'scheduleType':
          _$DigitalCertificateScheduleTypeEnumMap[instance.scheduleType]!,
    };

const _$DigitalCertificateScheduleTypeEnumMap = {
  DigitalCertificateScheduleType.inPerson: 'IN_PERSON',
  DigitalCertificateScheduleType.onlineSchedule: 'ONLINE_SCHEDULE',
  DigitalCertificateScheduleType.onlineQueue: 'ONLINE_QUEUE',
};
