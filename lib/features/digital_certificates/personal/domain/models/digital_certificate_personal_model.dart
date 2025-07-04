import 'package:freezed_annotation/freezed_annotation.dart';

part 'digital_certificate_personal_model.freezed.dart';
part 'digital_certificate_personal_model.g.dart';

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
class Place with _$Place {
  factory Place({
    required int id,
    required String address,
    required String distance,
  }) = _Place;

  factory Place.fromJson(Map<String, dynamic> json) => _$PlaceFromJson(json);
}


@unfreezed
class DigitalCertificatePersonalModel with _$DigitalCertificatePersonalModel {
  factory DigitalCertificatePersonalModel({
    required DigitalCertificateScheduleType scheduleType,
    DateTime? date,
    DateTime? time,
    Place? place,
  }) = _DigitalCertificatePersonalModel;

  factory DigitalCertificatePersonalModel.fromJson(Map<String, dynamic> json) =>
      _$DigitalCertificatePersonalModelFromJson(json);
}
