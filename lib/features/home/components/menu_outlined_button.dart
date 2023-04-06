import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';

class MenuOutlinedButton extends StatelessWidget {
  final String label;
  final String iconPath;
  final VoidCallback onTap;
  final String? notifications;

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
            width: 100,
            height: 110,
            margin: const EdgeInsets.only(right: 8, top: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: ApplicationColors.lightGrey80),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset(
                    iconPath,
                    color: ApplicationColors.baseBlue01,
                  ),
                  Text(
                    label,
                    style: ApplicationTypography.poppinsSemiBold(12, ApplicationColors.grey),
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
    if (notifications == null || notifications == 'null') return const SizedBox.shrink();

    return Container(
      width: 24,
      height: 24,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: ApplicationColors.lightRed,
      ),
      child: Center(
        child: Text(
          notifications ?? '',
          style: ApplicationTypography.poppinsMedium(14, ApplicationColors.white),
        ),
      ),
    );
  }
}
