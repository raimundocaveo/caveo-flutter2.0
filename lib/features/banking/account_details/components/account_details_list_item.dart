import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/svg_viewer.dart';

class AccountDetailsListItem extends StatelessWidget {
  final String title;
  final String description;
  final String? icon;
  final VoidCallback? onPressed;

  final TextStyle? titleStyle;
  final TextStyle? descriptionStyle;
  final TextStyle? iconStyle;
  final Color? borderColor;

  const AccountDetailsListItem({
    super.key,
    required this.title,
    required this.description,
    this.icon,
    this.onPressed,
    this.titleStyle,
    this.descriptionStyle,
    this.iconStyle,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(5),
      child: Material(
        color: AppColors.baseGrayLight,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(5),
          splashColor: Colors.black.withAlpha((0.1 * 255).toInt()),
          highlightColor: Colors.black.withAlpha((0.05 * 255).toInt()),
          splashFactory: InkRipple.splashFactory,
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(
                  color: borderColor ?? AppColors.baseGrayLight,
                  width: 5,
                ),
              ),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: titleStyle ?? AppFonts.golosTextRegular(12, AppColors.baseGreyBankingOnboardingText),
                      ),
                      Text(
                        description,
                        style: descriptionStyle ?? AppFonts.golosTextMedium(14, AppColors.baseGreyBankingOnboardingText),
                      ),
                    ],
                  ),
                ),
                if (icon != null) ...[
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: onPressed,
                    icon: SvgViewer(
                      assetPath: icon!,
                      color: iconStyle?.color ?? AppColors.baseGreyBankingOnboardingText,
                      width: iconStyle?.fontSize ?? 20,
                      height: iconStyle?.fontSize ?? 20,
                    ),
                  )
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
