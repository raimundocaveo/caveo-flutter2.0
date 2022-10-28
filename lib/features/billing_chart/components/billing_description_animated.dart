import 'package:flutter/material.dart';

import '../../../models/graphic.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';

class BillingDescriptionAnimated extends StatelessWidget {
  final String amount;
  final BillingStatus status;
  final bool isVisible;
  final l10n = Localize.instance.l10n;

  BillingDescriptionAnimated({super.key, required this.amount, required this.isVisible, required this.status});

  String get _selectTextDescription {
    if (status == BillingStatus.billed) return l10n.billedLabel;

    return l10n.requestedLabel;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: isVisible ? 1 : 0,
      duration: isVisible ? const Duration(milliseconds: 200) : const Duration(),
      child: Column(
        children: [
          Text(
            amount,
            style: ApplicationTypography.segoeSemiBoldDarkGray(25),
          ),
          const SizedBox(height: 20),
          Text(
            _selectTextDescription,
            style: ApplicationTypography.poppinsRegularDarkGray(16),
          ),
        ],
      ),
    );
  }
}
