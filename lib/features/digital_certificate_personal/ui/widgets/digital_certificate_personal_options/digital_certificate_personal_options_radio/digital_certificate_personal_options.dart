import '../../../../domain/models/digital_certificate_personal_model.dart';

class ScheduleOption {
  final DigitalCertificateScheduleType type;
  final String title;
  final String description;
  final bool isRecommended;

  ScheduleOption({
    required this.type,
    required this.title,
    required this.description,
    this.isRecommended = false,
  });
}
