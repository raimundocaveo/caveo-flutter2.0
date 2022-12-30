import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/utils/constants.dart';

class ExpansionItem {
  final String type;
  final double value;

  ExpansionItem({
    required this.type,
    required this.value,
  });

  String get iconPath {
    if (type == 'PROL') {
      return Constants.icSheetMoneyPath;
    }
    return Constants.icSheetPercentPath;
  }

  String typeDecription(Localization l10n) {
    if (type == 'DAS') return l10n.typeDASDescriptionLabel;
    if (type == 'DRF') return l10n.typeDRFDescriptionLabel;
    if (type == 'GA') return l10n.typeIRPFDescriptionLabel;
    if (type == 'TX') return l10n.taxOperationLabel;
    if (type == 'LU') return l10n.profitLabel;
    if (type == 'PROL') return l10n.salaryLabel;

    return l10n.otherLabel;
  }
}
