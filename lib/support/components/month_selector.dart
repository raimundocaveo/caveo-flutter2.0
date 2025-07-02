import 'package:flutter/material.dart';

import '../../design-system/tokens.dart';
import '../styles/app_colors.dart';
import '../utils/constants.dart';
import '../utils/svg_viewer.dart';

class MonthSelector extends StatelessWidget {
  final String monthName;
  final VoidCallback onTap;
  final Color? backgroundColor;
  final Color? outlineColor;
  final Color? labelColor;

  const MonthSelector({
    super.key,
    required this.monthName,
    required this.onTap,
    this.backgroundColor,
    this.outlineColor,
    this.labelColor,
  });

  @override
  Widget build(BuildContext context) {
    final borderAndTextColor = outlineColor ?? AppColors.whiteGrey12;
    final textColor = labelColor ?? borderAndTextColor;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
            horizontal: Tokens.spacing.s12, vertical: Tokens.spacing.s8),
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.transparent,
          border: Border.all(color: borderAndTextColor),
          borderRadius: BorderRadius.circular(Tokens.borderRadius.r999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgViewer(
              height: Tokens.spacing.s16,
              assetPath: Constants.icCalendarPath,
              color: Tokens.colors.neutralDark.s500,
            ),
            SizedBox(width: Tokens.spacing.s8),
            Text(
              monthName,
              overflow: TextOverflow.ellipsis,
              style: Tokens.typography.paragraph02Regular.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
            SizedBox(width: Tokens.spacing.s8),
            SvgViewer(
              assetPath: Constants.icAngleDownPath,
              color: textColor,
            ),
          ],
        ),
      ),
    );
  }
}
