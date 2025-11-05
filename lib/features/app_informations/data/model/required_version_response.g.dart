// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'required_version_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RequiredVersionResponse _$RequiredVersionResponseFromJson(
  Map<String, dynamic> json,
) => _RequiredVersionResponse(
  versionNumber: json['versionNumber'] as String,
  isRequired: json['isRequired'] as bool,
);

Map<String, dynamic> _$RequiredVersionResponseToJson(
  _RequiredVersionResponse instance,
) => <String, dynamic>{
  'versionNumber': instance.versionNumber,
  'isRequired': instance.isRequired,
};
