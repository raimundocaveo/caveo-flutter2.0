import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/svg_viewer.dart';

class MenuOutlinedButton extends StatelessWidget {
  final String label;
  final String iconPath;
  final VoidCallback onTap;
  final int? notifications;

  const MenuOutlinedButton({
    super.key,
    this.notifications,
    required this.label,
    required this.onTap,
    required this.iconPath,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          Container(
            width: 104,
            height: 112,
            margin: const EdgeInsets.only(right: 8, top: 8),
            decoration: BoxDecoration(
              color: AppColors.green,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgViewer(
                    assetPath: iconPath,
                    color: Colors.white,
                  ),
                  Text(
                    label,
                    style: AppFonts.golosTextMedium(12, AppColors.white),
                  )
                ],
              ),
            ),
          ),
          _selectBadgeWidget(),
        ],
      ),
    );
  }

  Widget _selectBadgeWidget() {
    final quantity = notifications;
    if (quantity == null || quantity == 0) return const SizedBox.shrink();

    return Container(
      width: 24,
      height: 24,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: ApplicationColors.lightRed,
      ),
      child: Center(
        child: Text(
          quantity.toString(),
          style: AppFonts.golosTextMedium(14, AppColors.white),
        ),
      ),
    );
  }
}
