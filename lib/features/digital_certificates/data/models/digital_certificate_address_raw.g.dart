// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'digital_certificate_address_raw.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DigitalCertificateAddressRawImpl _$$DigitalCertificateAddressRawImplFromJson(
        Map<String, dynamic> json) =>
    _$DigitalCertificateAddressRawImpl(
      id: (json['id'] as num).toInt(),
      cep: json['cep'] as String,
      city: json['city'] as String,
      complement: json['complement'] as String,
      address: json['address'] as String,
      number: json['number'] as String,
      state: json['state'] as String,
      neighborhood: json['neighborhood'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$$DigitalCertificateAddressRawImplToJson(
        _$DigitalCertificateAddressRawImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'cep': instance.cep,
      'city': instance.city,
      'complement': instance.complement,
      'address': instance.address,
      'number': instance.number,
      'state': instance.state,
      'neighborhood': instance.neighborhood,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };
