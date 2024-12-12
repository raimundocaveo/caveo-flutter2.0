import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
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
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor: backgroundColor ?? AppColors.transparent,
        side: BorderSide(color: outlineColor ?? AppColors.whiteGrey12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgViewer(
            height: 16,
            assetPath: Constants.icCalendarPath,
            color: labelColor ?? AppColors.white,
          ),
          const SizedBox(width: 8),
          Text(
            monthName,
            overflow: TextOverflow.ellipsis,
            style: AppFonts.golosTextMedium(10, labelColor ?? AppColors.white),
          ),
          const SizedBox(width: 8),
          SvgViewer(
              assetPath: Constants.icAngleDownPath,
              color: labelColor ?? AppColors.white),
        ],
      ),
    );
  }
}
