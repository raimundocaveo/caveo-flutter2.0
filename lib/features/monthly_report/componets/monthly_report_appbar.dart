import 'package:flutter/material.dart';

import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/localize.dart';

class MonthlyReportAppBar extends StatelessWidget {
  final String month;
  final String year;
  final bool isLoading;
  final void Function() onTap;
  final String netRevenue;
  final Widget bottomDescription;

  const MonthlyReportAppBar({
    super.key,
    required this.bottomDescription,
    required this.netRevenue,
    required this.month,
    required this.year,
    required this.onTap,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 36),
      decoration: BoxDecorationApp.decorationCircular,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          GestureDetector(
            onTap: onTap,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  month,
                  style: ApplicationTypography.poppinsSemiBold(20, ApplicationColors.white),
                ),
                const SizedBox(width: 4),
                Text(
                  year,
                  style: ApplicationTypography.poppinsRegular(20, ApplicationColors.white),
                ),
                const Icon(Icons.arrow_drop_down, color: ApplicationColors.white),
              ],
            ),
          ).placeholder(isLoading: isLoading),
          const SizedBox(height: 20),
          Text(
            l10n.monthlyReportTotalMessage,
            style: ApplicationTypography.segoeBold(22, ApplicationColors.white),
          ).placeholder(isLoading: isLoading),
          const SizedBox(height: 15),
          Text(
            netRevenue,
            style: ApplicationTypography.segoeBold(36, ApplicationColors.lightGreen),
          ).placeholder(isLoading: isLoading),
          const SizedBox(height: 15),
          const Divider(thickness: 0.15, color: ApplicationColors.white),
          const SizedBox(height: 10),
          bottomDescription,
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
