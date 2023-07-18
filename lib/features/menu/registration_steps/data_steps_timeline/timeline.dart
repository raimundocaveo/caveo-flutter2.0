import '../../../../support/utils/constants.dart';
import '../../../../support/utils/localize.dart';
import '../models/item.dart';

class Timeline {
  static List get getData {
    late final l10n = Localize.instance.l10n;

    return <Step>[
      Step(title: l10n.documentCollectionTitle, iconPath: Constants.icPagesPath),
      Step(title: l10n.digitalCertificateTitle, iconPath: Constants.icCertificatePath),
      Step(title: l10n.socialContractTitle, iconPath: Constants.icMagnifierPath),
      Step(title: l10n.certificatePjTitle, iconPath: Constants.icCertificatePath),
      Step(title: l10n.municipalRegistrationTitle, iconPath: Constants.icCheckPagePath),
      Step(title: l10n.taxRegimeTitle, iconPath: Constants.icDoctorPath),
      Step(title: l10n.certificateNfseTitle, iconPath: Constants.icPagesPath),
      Step(title: l10n.regularizedCompanyTitle, iconPath: Constants.icTodoPath),
    ];
  }
}
