import '../../../support/extensions/string_validations.dart';
import '../../../support/remote_config/remote_config_provider.dart';
import '../../../support/remote_config/remote_config_values.dart';
import '../models/digital_certificate_models.dart';

abstract class ValidateDigitalCertificateUseCaseProtocol {
  DigitalCertificateStatus getDigitalCertificateStatus(String? deadline);
  bool enabled();
}

class ValidateDigitalCertificateUseCase extends ValidateDigitalCertificateUseCaseProtocol {
  final RemoteConfigProviderProtocol remoteConfig;

  ValidateDigitalCertificateUseCase(this.remoteConfig);

  @override
  DigitalCertificateStatus getDigitalCertificateStatus(String? deadline) {
    debugPrint('DEADLINE: ${deadline}');
    debugPrint('DEADLINE: ${deadline.isNullOrEmpty()}');
    debugPrint(deadline.isNullOrEmpty());
    if (deadline.isNullOrEmpty()) return DigitalCertificateStatus.notFound;

    final deadlineDate = DateTime.parse(deadline!);

    final daysUntilDeadline = deadlineDate.difference(DateTime.now()).inDays;

    if (daysUntilDeadline <= 0) return DigitalCertificateStatus.expired;

    if (daysUntilDeadline <= 30) return DigitalCertificateStatus.expiring;

    return DigitalCertificateStatus.valid;
  }

  @override
  bool enabled() {
    return remoteConfig.getBoolean(RemoteConfigValues.alertDigitalCertificateDeadline.valueKey);
  }
}
