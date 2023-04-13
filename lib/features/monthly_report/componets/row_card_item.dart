import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';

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
    if (accentColor == colorValue) return colorValue;

    return ApplicationColors.lightGrey03;
  }

  Color get _selectIconColor {
    if (accentColor == colorValue) return colorValue;

    return ApplicationColors.lightGrey02;
  }

  TextStyle get _selectLabelStyle {
    if (accentColor == colorValue) return ApplicationTypography.poppinsSemiBold(12, ApplicationColors.greyMiddle);

    return ApplicationTypography.poppinsMedium(12, ApplicationColors.grey);
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecorationApp.decorationCard.copyWith(
            color: _selectColor.withOpacity(0.1),
            border: Border.all(color: _selectColor),
          ),
          height: 115,
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SvgPicture.asset(
                  iconPath,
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
                      style: ApplicationTypography.poppinsMedium(16, _selectIconColor),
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
