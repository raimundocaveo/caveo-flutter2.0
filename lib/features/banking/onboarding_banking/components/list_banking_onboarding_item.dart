import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

class ListBankingOnboardingItem extends StatelessWidget {
  final String title;
  final String description;
  final String? icon;
  
  final TextStyle? titleStyle;
  final TextStyle? descriptionStyle;
  final TextStyle? iconStyle;

  final Color? borderColor;

  const ListBankingOnboardingItem({
    super.key,
    required this.title,
    required this.description,
    this.icon,
    this.titleStyle,
    this.descriptionStyle,
    this.iconStyle,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(
            color: borderColor ?? AppColors.baseGrayLight,
            width: 5,
          ),
        ),
        borderRadius: BorderRadius.circular(5),
        color: AppColors.baseGrayLight
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: titleStyle ?? AppFonts.golosTextMedium(14, AppColors.baseGreyBankingOnboardingText)
            ),
            Text(
              description,
              style: descriptionStyle ?? AppFonts.golosTextRegular(12, AppColors.baseGreyBankingOnboardingText),
            )
          ],
        ),
      ),
    );
  }
}
