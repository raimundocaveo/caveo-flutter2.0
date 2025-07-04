import 'package:freezed_annotation/freezed_annotation.dart';

part 'digital_certificate_address_raw.freezed.dart';
part 'digital_certificate_address_raw.g.dart';

@unfreezed
class DigitalCertificateAddressRaw with _$DigitalCertificateAddressRaw {
  factory DigitalCertificateAddressRaw({
    required int id,
    required String cep,
    required String city,
    required String complement,
    required String address,
    required String number,
    required String state,
    required String neighborhood,
    required double latitude,
    required double longitude,
  }) = _DigitalCertificateAddressRaw;

  factory DigitalCertificateAddressRaw.fromJson(Map<String, dynamic> json) => _$DigitalCertificateAddressRawFromJson(json);
}