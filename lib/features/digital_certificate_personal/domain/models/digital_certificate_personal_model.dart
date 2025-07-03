import 'package:freezed_annotation/freezed_annotation.dart';

part 'digital_certificate_personal_model.freezed.dart';
part 'digital_certificate_personal_model.g.dart';

@JsonEnum()
enum DigitalCertificateScheduleType {
  @JsonValue('IN_PERSON')
  inPerson,

  @JsonValue('ONLINE_QUEUE')
  onlineQueue,
}

extension DigitalCertificateScheduleTypeX on DigitalCertificateScheduleType {
  String get translated {
    switch (this) {
      case DigitalCertificateScheduleType.inPerson:
        return 'Presencial';
      case DigitalCertificateScheduleType.onlineQueue:
        return 'Fila de atendimento';
    }
  }
}

@unfreezed
class DigitalCertificatePersonalModel with _$DigitalCertificatePersonalModel {
  factory DigitalCertificatePersonalModel({
    required DigitalCertificateScheduleType scheduleType,
  }) = _DigitalCertificatePersonalModel;

  factory DigitalCertificatePersonalModel.fromJson(Map<String, dynamic> json) =>
      _$DigitalCertificatePersonalModelFromJson(json);
}
