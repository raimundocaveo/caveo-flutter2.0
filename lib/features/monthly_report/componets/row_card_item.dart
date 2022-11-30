import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';

class RowCardItem extends StatelessWidget {
  final String title;
  final String? value;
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
    if (accentColor == colorValue) return colorValue.withOpacity(0.2);

    return ApplicationColors.lightGray03;
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecorationApp.decorationCard.copyWith(color: _selectColor),
          height: 115,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SvgPicture.asset(iconPath),
              Text(title, style: ApplicationTypography.segoeBold(12, ApplicationColors.darkGray)),
              FittedBox(
                fit: BoxFit.cover,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    value ?? '-',
                    style: ApplicationTypography.segoeSemiBold(24, colorValue),
                  ),
                ),
              ),
            ],
          ),
        ).placeholder(isLoading: isLoading),
      ),
    );
  }
}
