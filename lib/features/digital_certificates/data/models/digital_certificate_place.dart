import 'package:freezed_annotation/freezed_annotation.dart';

part 'digital_certificate_place.freezed.dart';
part 'digital_certificate_place.g.dart';

@unfreezed
class DigitalCertificatePlace with _$DigitalCertificatePlace {
  factory DigitalCertificatePlace({
    required int id,
    required String address,
    String? distance,
    @Default(false)
    bool isRecommended
  }) = _DigitalCertificatePlace;

  factory DigitalCertificatePlace.fromJson(Map<String, dynamic> json) => _$DigitalCertificatePlaceFromJson(json);
}
