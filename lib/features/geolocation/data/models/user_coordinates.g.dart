// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_coordinates.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserCoordinatesImpl _$$UserCoordinatesImplFromJson(
        Map<String, dynamic> json) =>
    _$UserCoordinatesImpl(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$$UserCoordinatesImplToJson(
        _$UserCoordinatesImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };
