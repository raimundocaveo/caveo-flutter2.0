import 'package:freezed_annotation/freezed_annotation.dart';

import 'digital_certificate_model.dart';

part 'digital_certificate_schedule_option.freezed.dart';
part 'digital_certificate_schedule_option.g.dart';

@freezed
class DigitalCertificateScheduleOption with _$DigitalCertificateScheduleOption {
  const factory DigitalCertificateScheduleOption({
    required DigitalCertificateScheduleType type,
    @Default(false) bool isRecommended,
  }) = _DigitalCertificateScheduleOption;

  factory DigitalCertificateScheduleOption.fromJson(
          Map<String, dynamic> json) =>
      _$DigitalCertificateScheduleOptionFromJson(json);
}
