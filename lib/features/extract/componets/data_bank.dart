import 'package:flutter/material.dart';

import '../../../support/components/row_bottom.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/localize.dart';

class DataBank extends StatelessWidget {
  final String bank;
  final String agency;
  final String account;
  final bool isLoading;

  const DataBank({
    super.key,
    required this.bank,
    required this.agency,
    required this.account,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecorationApp.decorationCircular,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const Divider(thickness: 0.10, color: ApplicationColors.white),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                child: ResumeReportItem(
                  subtitle: bank,
                  isLoading: isLoading,
                  title: l10n.bankLabel,
                ),
              ),
              Expanded(
                child: ResumeReportItem(
                  subtitle: account,
                  isLoading: isLoading,
                  title: l10n.accountLabel,
                ),
              ),
              Expanded(
                child: ResumeReportItem(
                  subtitle: agency,
                  isLoading: isLoading,
                  title: l10n.agencyLabel,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
