import '../../data/models/digital_certificate_model.dart';

class ScheduleTypeOptions {
  final DigitalCertificateScheduleType type;
  final bool isRecommended;

  ScheduleTypeOptions({
    required this.type,
    this.isRecommended = false,
  });
}
