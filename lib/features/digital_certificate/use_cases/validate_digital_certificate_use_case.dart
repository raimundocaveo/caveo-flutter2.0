import '../../../support/extensions/string_validations.dart';
import '../models/digital_certificate_models.dart';

abstract class ValidateDigitalCertificateUseCaseProtocol {
  DigitalCertificateStatus getDigitalCertificateStatus(String? deadline);
}

class ValidateDigitalCertificateUseCase extends ValidateDigitalCertificateUseCaseProtocol {
  @override
  DigitalCertificateStatus getDigitalCertificateStatus(String? deadline) {
    if (deadline.isNullOrEmpty()) return DigitalCertificateStatus.notFound;

    final deadlineDate = DateTime.parse(deadline!);

    final daysUntilDeadline = deadlineDate.difference(DateTime.now()).inDays;

    if (daysUntilDeadline <= 0) return DigitalCertificateStatus.expired;

    if (daysUntilDeadline <= 30) return DigitalCertificateStatus.expiring;

    return DigitalCertificateStatus.valid;
  }
}
