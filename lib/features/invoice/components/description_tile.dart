import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/svg_viewer.dart';

class DescriptionTile extends StatelessWidget {
  final String title;
  final String iconPath;

  const DescriptionTile({super.key, required this.title, required this.iconPath});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgViewer(
          assetPath: iconPath,
          colorFilter: const ColorFilter.mode(AppColors.blueHight, BlendMode.srcIn),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            title,
            overflow: TextOverflow.ellipsis,
            style: AppFonts.golosTextRegular(14, AppColors.black),
          ),
        )
      ],
    );
  }
}
