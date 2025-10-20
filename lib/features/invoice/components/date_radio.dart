import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';
import '../billing_date/invoice_date_view_model.dart';

class DateRadio extends StatelessWidget {
  final String title;
  final DateMode radioValue;
  final DateMode radioGroup;
  final void Function(DateMode? dateMode) onTap;

  const DateRadio(
      {super.key, required this.radioGroup, required this.title, required this.onTap, required this.radioValue});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(radioValue),
      child: Container(
        height: 56,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.lightGrey02.withAlpha(76)), // 0.3 * 255 = 76
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.blueHight.withAlpha(13), // 0.05 * 255 = 12.75
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Center(
                child: SvgViewer(
                  assetPath: Constants.icCalendarPath,
                  color: AppColors.blueHight,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Text(
              title,
              style: AppFonts.golosTextMedium(14, AppColors.black),
            ),
            const Spacer(),
            Radio<DateMode>(
              value: radioValue,
              groupValue: radioGroup,
              onChanged: onTap,
            )
          ],
        ),
      ),
    );
  }
}
