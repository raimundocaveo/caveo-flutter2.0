import 'package:flutter/material.dart';

import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';

class MonthlyReportAppBar extends StatelessWidget {
  final String netRevenue;
  final String month;
  final String year;
  final Function() onTap;
  final Widget bottomDescription;
  final bool isLoading;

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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 36),
      decoration: BoxDecorationApp.decorationCircular,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          isLoading
              ? Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(4)),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.topRight,
                      colors: [const Color(0xffF8F8F8).withOpacity(0.4), const Color(0xffF8F8F8).withOpacity(0.7)],
                    ),
                  ),
                  height: 22,
                  width: 130,
                )
              : InkWell(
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
                ),
          const SizedBox(height: 20),
          isLoading
              ? Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(4)),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.topRight,
                      colors: [const Color(0xffF8F8F8).withOpacity(0.4), const Color(0xffF8F8F8).withOpacity(0.7)],
                    ),
                  ),
                  height: 22,
                  width: 200,
                )
              : Text(
                  'Esse mês você vai receber...',
                  style: ApplicationTypography.segoeBold(20, ApplicationColors.white),
                ),
          const SizedBox(height: 20),
          isLoading
              ? Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(4)),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.topRight,
                      colors: [const Color(0xffF8F8F8).withOpacity(0.4), const Color(0xffF8F8F8).withOpacity(0.7)],
                    ),
                  ),
                  height: 22,
                  width: 130,
                )
              : Text(netRevenue, style: ApplicationTypography.segoeBold(36, ApplicationColors.green)),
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
