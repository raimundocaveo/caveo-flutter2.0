import '../../../../domain/models/digital_certificate_personal_model.dart';

class ScheduleOption {
  final DigitalCertificateScheduleType type;
  final bool isRecommended;

  ScheduleOption({
    required this.type,
    this.isRecommended = false,
  });
}
