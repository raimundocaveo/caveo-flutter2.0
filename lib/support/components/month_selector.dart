import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../utils/constants.dart';
import '../utils/svg_viewer.dart';

class MonthSelector extends StatelessWidget {
  final String monthName;
  final VoidCallback onTap;

  const MonthSelector({super.key, required this.monthName, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.transparent,
        side: const BorderSide(color: AppColors.whiteGrey12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SvgViewer(
            height: 16,
            assetPath: Constants.icCalendarPath,
            colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
          ),
          const SizedBox(width: 8),
          Text(
            monthName,
            overflow: TextOverflow.ellipsis,
            style: AppFonts.golosTextMedium(10, AppColors.white),
          ),
          const SizedBox(width: 8),
          const SvgViewer(assetPath: Constants.icAngleDownPath),
        ],
      ),
    );
  }
}
