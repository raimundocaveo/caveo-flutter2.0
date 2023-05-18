import 'package:flutter/material.dart';

import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/svg_viewer.dart';

class RowCardItem extends StatelessWidget {
  final String title;
  final String value;
  final String iconPath;
  final Color colorValue;
  final Color accentColor;
  final bool isLoading;
  final void Function()? onTap;

  const RowCardItem({
    super.key,
    this.onTap,
    required this.accentColor,
    required this.title,
    required this.value,
    required this.iconPath,
    required this.colorValue,
    required this.isLoading,
  });

  Color get _selectColor {
    if (accentColor == colorValue) return colorValue.withOpacity(0.1);

    return ApplicationColors.lightGrey03;
  }

  Color get _selectBorderColor {
    if (accentColor == colorValue) return colorValue;

    return ApplicationColors.lightGrey03;
  }

  Color get _selectIconColor {
    if (accentColor == colorValue) return colorValue;

    return ApplicationColors.lightGrey02;
  }

  TextStyle get _selectLabelStyle {
    if (accentColor == colorValue) return AppFonts.golosTextMedium(12, AppColors.blackColor);

    return AppFonts.golosTextMedium(12, AppColors.greyMiddle);
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecorationApp.decorationCard.copyWith(
            color: _selectColor,
            border: Border.all(color: _selectBorderColor),
          ),
          height: 115,
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SvgViewer(
                  assetPath: iconPath,
                  colorFilter: ColorFilter.mode(_selectIconColor, BlendMode.srcIn),
                ),
                Text(
                  title,
                  style: _selectLabelStyle,
                  textAlign: TextAlign.center,
                ),
                FittedBox(
                  fit: BoxFit.cover,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      value,
                      style: AppFonts.golosTextMedium(16, _selectIconColor),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ).placeholder(isLoading: isLoading),
      ),
    );
  }
}
