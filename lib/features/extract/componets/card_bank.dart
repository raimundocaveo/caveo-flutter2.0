// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/svg_viewer.dart';

class CardBank extends StatelessWidget {
  final String value;
  final String bank;
  final String agency;
  final String account;
  final bool isVisible;
  final VoidCallback onTap;

  const CardBank({
    super.key,
    required this.value,
    required this.bank,
    required this.agency,
    required this.account,
    required this.isVisible,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      color: AppColors.blue01,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 28),
        child: Column(
          children: [
            Column(
              children: [
                Text(
                  l10n.balanceAvailableTitle,
                  style: AppFonts.golosTextMedium(12, AppColors.green),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _valueAccount(),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: onTap,
                      child: SvgViewer(
                        assetPath: isVisible ? Constants.icOpenEyePath : Constants.icCloseEyePath,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              Column(
                children: [
                  Text(
                    l10n.bankLabel,
                    style: AppFonts.golosTextMedium(12, AppColors.green),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    bank,
                    style: AppFonts.golosTextMedium(16, AppColors.white),
                  ),
                ],
              ),
              Column(
                children: [
                  Text(
                    l10n.agencyLabel,
                    style: AppFonts.golosTextMedium(12, AppColors.green),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    agency,
                    style: AppFonts.golosTextMedium(16, AppColors.white),
                  ),
                ],
              ),
              Column(
                children: [
                  Text(
                    l10n.accountLabel,
                    style: AppFonts.golosTextMedium(12, AppColors.green),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    account,
                    style: AppFonts.golosTextMedium(16, AppColors.white),
                  ),
                ],
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _valueAccount() {
    if (isVisible) {
      return Text(
        value,
        style: AppFonts.golosTextSemiBold(28, AppColors.white),
      );
    } else {
      return const SvgViewer(assetPath: Constants.icHideValueAccountPath);
    }
  }
}
