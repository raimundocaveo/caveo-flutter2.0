import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/application_colors.dart';
import '../utils/constants.dart';

class LargeButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const LargeButton({super.key, required this.onTap, required this.label});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      highlightColor: ApplicationColors.transparent,
      child: Container(
        height: 52,
        width: double.maxFinite,
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: ApplicationColors.green,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: AppFonts.golosTextMedium(16, AppColors.white),
              ),
              SvgPicture.asset(Constants.icAngleRightPath)
            ],
          ),
        ),
      ),
    );
  }
}
