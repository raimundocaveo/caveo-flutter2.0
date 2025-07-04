// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_digital_certificate_places_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetDigitalCertificatePlacesResponseImpl
    _$$GetDigitalCertificatePlacesResponseImplFromJson(
            Map<String, dynamic> json) =>
        _$GetDigitalCertificatePlacesResponseImpl(
          places: (json['places'] as List<dynamic>)
              .map((e) =>
                  DigitalCertificatePlace.fromJson(e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$$GetDigitalCertificatePlacesResponseImplToJson(
        _$GetDigitalCertificatePlacesResponseImpl instance) =>
    <String, dynamic>{
      'places': instance.places,
    };
