import 'package:flutter/material.dart';

import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';

class ExpandedTileItem extends StatelessWidget {
  final String title;
  final String? subtitle;

  const ExpandedTileItem({
    super.key,
    this.subtitle,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              title,
              style: AppFonts.golosTextRegular(12, AppColors.lightGrey),
            ),
          ),
          Flexible(
            child: Text(
              subtitle ?? '',
              style: AppFonts.golosTextRegular(12, AppColors.lightGrey),
            ),
          ).visibility(subtitle != null),
        ],
      ),
    );
  }
}
