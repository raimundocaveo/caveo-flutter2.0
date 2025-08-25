import 'package:freezed_annotation/freezed_annotation.dart';

import 'digital_certificate_place.dart';

part 'digital_certificate_model.freezed.dart';
part 'digital_certificate_model.g.dart';

@JsonEnum()
enum DigitalCertificateScheduleType {
  @JsonValue('IN_PERSON')
  inPerson,

  @JsonValue('ONLINE_SCHEDULE')
  onlineSchedule,

  @JsonValue('ONLINE_QUEUE')
  onlineQueue,
}

extension DigitalCertificateScheduleTypeX on DigitalCertificateScheduleType {
  String get translated {
    switch (this) {
      case DigitalCertificateScheduleType.inPerson:
        return 'Agendamento Presencial';
      case DigitalCertificateScheduleType.onlineSchedule:
        return 'Agendamento Online';
      case DigitalCertificateScheduleType.onlineQueue:
        return 'Fila de atendimento';
    }
  }

  String get description {
    switch (this) {
      case DigitalCertificateScheduleType.inPerson:
        return 'O agendamento ocorrerá no local selecionado e na data agendada.';
      case DigitalCertificateScheduleType.onlineSchedule:
        return 'O agendamento ocorrerá por videoconferência dentro do aplicativo.';
      case DigitalCertificateScheduleType.onlineQueue:
        return 'Seu atendimento será realizado agora por videoconferência.';
    }
  }
}


@unfreezed
class DigitalCertificateModel with _$DigitalCertificateModel {
  factory DigitalCertificateModel({
    required DigitalCertificateScheduleType scheduleType,
    DateTime? date,
    DateTime? time,
    DigitalCertificatePlace? place,
  }) = _DigitalCertificateModel;

  factory DigitalCertificateModel.fromJson(Map<String, dynamic> json) =>
      _$DigitalCertificateModelFromJson(json);
}
