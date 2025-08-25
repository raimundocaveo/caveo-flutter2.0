import '../../../../data/models/digital_certificate_model.dart';

class PersonalOptionsOption {
  final DigitalCertificateScheduleType type;  
  final bool isRecommended;   

  PersonalOptionsOption({
    required this.type,
    this.isRecommended = false,
  });
}
