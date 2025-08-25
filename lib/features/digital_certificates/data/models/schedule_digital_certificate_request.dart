import 'package:freezed_annotation/freezed_annotation.dart';

import 'digital_certificate_model.dart';

part 'schedule_digital_certificate_request.freezed.dart';
part 'schedule_digital_certificate_request.g.dart';

@JsonEnum()
enum DigitalCertificateType {
  @JsonValue('PERSONAL')
  personal,

  @JsonValue('LEGAL_PERSON')
  legalPerson,
}

@unfreezed
sealed class ScheduleDigitalCertificateRequest
    with _$ScheduleDigitalCertificateRequest {
  factory ScheduleDigitalCertificateRequest({
    required DigitalCertificateScheduleType type,
    required DigitalCertificateType digitalCertificateType,
    required DateTime date,
    required DateTime time,
    int? placeId,
  }) = _ScheduleDigitalCertificateRequest;

  factory ScheduleDigitalCertificateRequest.fromJson(
          Map<String, dynamic> json) =>
      _$ScheduleDigitalCertificateRequestFromJson(json);
}
