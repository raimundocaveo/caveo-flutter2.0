import 'package:flutter/material.dart';

import '../../../../../support/styles/app_colors.dart';
import '../../../../../support/styles/app_fonts.dart';
import '../../../../../support/utils/svg_viewer.dart';

class MonthlyInvoiceItem extends StatelessWidget {
  final String icon;
  final String title;
  final String date;
  final String value;
  final String jobLabel;

  void Function()? onTap;

  MonthlyInvoiceItem({
    super.key,
    required this.icon,
    required this.title,
    required this.date,
    required this.value,
    required this.jobLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(color: Colors.black12),
          ),
          padding: EdgeInsets.zero,
        ),
        onPressed: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 8,
          ),
          child: Row(
            children: [
              Container(
                margin: const EdgeInsets.only(right: 8),
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: SvgViewer(
                    assetPath: icon,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppFonts.golosTextMedium(
                        14,
                        AppColors.darkGrey01,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      date,
                      style: AppFonts.golosTextMedium(
                        12,
                        AppColors.lightGrey04,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      value,
                      style: AppFonts.golosTextMedium(14, AppColors.darkGrey01),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      jobLabel,
                      style: AppFonts.golosTextMedium(
                        12,
                        AppColors.lightGrey04,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
