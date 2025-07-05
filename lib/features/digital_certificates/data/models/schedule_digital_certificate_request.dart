import 'package:freezed_annotation/freezed_annotation.dart';

import '../../personal/domain/models/digital_certificate_personal_model.dart';

part 'schedule_digital_certificate_request.freezed.dart';
part 'schedule_digital_certificate_request.g.dart';

@unfreezed
sealed class ScheduleDigitalCertificateRequest with _$ScheduleDigitalCertificateRequest {
  factory ScheduleDigitalCertificateRequest({
    required DigitalCertificateScheduleType type,
    required DateTime date,
    required DateTime time,
    int? placeId,
  }) = _ScheduleDigitalCertificateRequest;

  factory ScheduleDigitalCertificateRequest.fromJson(Map<String, dynamic> json) => _$ScheduleDigitalCertificateRequestFromJson(json);
}