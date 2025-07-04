import '../../../domain/models/digital_certificate_personal_model.dart';

class PersonalOptionsOption {
  final DigitalCertificateScheduleType type;
  final bool isRecommended;

  PersonalOptionsOption({
    required this.type,
    this.isRecommended = false,
  });
}
