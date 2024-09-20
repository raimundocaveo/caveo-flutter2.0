import '../../../support/extensions/string_validations.dart';
import '../models/digital_certificate_models.dart';

abstract class ValidateDigitalCertificateUseCaseProtocol {
  CertificateStatus getDigitalCertificateStatus(String? deadline);
}

class ValidateDigitalCertificateUseCase extends ValidateDigitalCertificateUseCaseProtocol {
  @override
  CertificateStatus getDigitalCertificateStatus(String? deadline) {
    if (deadline.isNullOrEmpty()) return CertificateStatus.notFound;

    final deadlineDate = DateTime.parse(deadline!);

    final daysUntilDeadline = deadlineDate.difference(DateTime.now()).inDays;

    if (daysUntilDeadline <= 0) return CertificateStatus.expired;

    if (daysUntilDeadline <= 30) return CertificateStatus.expiring;

    return CertificateStatus.valid;
  }
}
