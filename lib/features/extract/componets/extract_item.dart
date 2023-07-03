import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';

class ExtractItem extends StatelessWidget {
  final String title;
  final String date;
  final String value;
  final String type;

  const ExtractItem({
    super.key,
    required this.title,
    required this.date,
    required this.value,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Row(
        children: [
          SvgViewer(
            assetPath: _iconSituation(),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.golosTextMedium(14, AppColors.darkGrey01),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.golosTextRegular(12, AppColors.lightGrey04),
                  )
                ],
              ),
            ),
          ),
          Text(
            value,
            style: AppFonts.golosTextMedium(14, AppColors.darkGrey01),
          )
        ],
      ),
    );
  }

  String _iconSituation() {
    if (type == Constants.expenseTaxType) {
      return Constants.icArrowDownPath;
    } else {
      return Constants.icArrowUpPath;
    }
  }
}
