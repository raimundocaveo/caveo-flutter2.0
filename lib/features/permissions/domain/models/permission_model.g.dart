// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'permission_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PermissionModelImpl _$$PermissionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PermissionModelImpl(
      title: json['title'] as String,
      description: json['description'] as String,
      isGranted: json['isGranted'] as bool,
      isRequired: json['isRequired'] as bool,
      isOpenSettingsRequired: json['isOpenSettingsRequired'] as bool,
    );

Map<String, dynamic> _$$PermissionModelImplToJson(
        _$PermissionModelImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'isGranted': instance.isGranted,
      'isRequired': instance.isRequired,
      'isOpenSettingsRequired': instance.isOpenSettingsRequired,
    };
