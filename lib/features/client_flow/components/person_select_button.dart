import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/svg_viewer.dart';

class PersonSelectButton extends StatelessWidget {
  final String label;
  final String groupLabel;
  final String iconPath;
  final VoidCallback onTap;

  const PersonSelectButton({
    super.key,
    required this.label,
    required this.iconPath,
    required this.onTap,
    required this.groupLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Container(
        height: 72,
        decoration: BoxDecoration(
          color: label != groupLabel ? AppColors.white : AppColors.blue.withOpacity(0.1),
          border: Border.all(color: _selectColor()),
          borderRadius: const BorderRadius.all(Radius.circular(8)),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: SvgViewer(
                    assetPath: iconPath,
                    colorFilter: ColorFilter.mode(_selectColor(), BlendMode.srcIn),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: AppFonts.golosTextMedium(16, _selectColor()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _selectColor() {
    return label != groupLabel ? AppColors.lightGrey : AppColors.blueHight;
  }
}
