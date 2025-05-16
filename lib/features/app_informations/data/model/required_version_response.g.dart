// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'required_version_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RequiredVersionResponseImpl _$$RequiredVersionResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$RequiredVersionResponseImpl(
      versionNumber: json['versionNumber'] as String,
      isRequired: json['isRequired'] as bool,
    );

Map<String, dynamic> _$$RequiredVersionResponseImplToJson(
        _$RequiredVersionResponseImpl instance) =>
    <String, dynamic>{
      'versionNumber': instance.versionNumber,
      'isRequired': instance.isRequired,
    };
