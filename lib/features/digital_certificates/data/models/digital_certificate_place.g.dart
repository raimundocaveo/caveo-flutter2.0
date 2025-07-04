// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'digital_certificate_place.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DigitalCertificatePlaceImpl _$$DigitalCertificatePlaceImplFromJson(
        Map<String, dynamic> json) =>
    _$DigitalCertificatePlaceImpl(
      id: (json['id'] as num).toInt(),
      address: json['address'] as String,
      distance: json['distance'] as String?,
      isRecommended: json['isRecommended'] as bool? ?? false,
    );

Map<String, dynamic> _$$DigitalCertificatePlaceImplToJson(
        _$DigitalCertificatePlaceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'address': instance.address,
      'distance': instance.distance,
      'isRecommended': instance.isRecommended,
    };
