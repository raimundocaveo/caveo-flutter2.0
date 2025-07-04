import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/models/digital_certificate_place.dart';

part 'get_digital_certificate_places_response.freezed.dart';
part 'get_digital_certificate_places_response.g.dart';

@freezed
class GetDigitalCertificatePlacesResponse with _$GetDigitalCertificatePlacesResponse {
  const factory GetDigitalCertificatePlacesResponse.success({
    required List<DigitalCertificatePlace> places,
  }) = _GetDigitalCertificatePlacesResponse;

  factory GetDigitalCertificatePlacesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetDigitalCertificatePlacesResponseFromJson(json);
}