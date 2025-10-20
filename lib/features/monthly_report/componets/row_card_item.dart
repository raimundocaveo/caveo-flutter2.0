import 'package:flutter/material.dart';

import '../../../support/components/default_tooltip.dart';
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
  final bool? isLoading;
  final String tooltipMessage;

  final void Function()? onTap;

  const RowCardItem({
    super.key,
    this.onTap,
    this.isLoading,
    this.tooltipMessage = '',
    required this.accentColor,
    required this.title,
    required this.value,
    required this.iconPath,
    required this.colorValue,
  });

  Color get _selectColor {
    if (accentColor == colorValue) return colorValue.withAlpha(25); // 0.1 * 255 = 25.5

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
    if (accentColor == colorValue) return AppFonts.golosTextMedium(12, AppColors.black);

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
            child: Stack(
              alignment: Alignment.center,
              children: [
                DefaultTooltip(
                  isVisible: tooltipMessage.isNotEmpty,
                  message: tooltipMessage,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SvgViewer(
                      assetPath: iconPath,
                      color: _selectIconColor,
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
              ],
            ),
          ),
        ).placeholder(isLoading: isLoading ?? false),
      ),
    );
  }
}
