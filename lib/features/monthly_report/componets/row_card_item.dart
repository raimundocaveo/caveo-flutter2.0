import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';

class RowCardItem extends StatelessWidget {
  final String title;
  final String value;
  final String iconPath;
  final Color colorValue;
  final Color accentColor;
  final Function()? onTap;

  const RowCardItem({
    super.key,
    this.onTap,
    required this.accentColor,
    required this.title,
    required this.value,
    required this.iconPath,
    required this.colorValue,
  });

  Color get _selectColor {
    if (accentColor == colorValue) return colorValue.withOpacity(0.12);

    return ApplicationColors.lightGray03;
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        splashColor: ApplicationColors.transparent,
        highlightColor: ApplicationColors.transparent,
        onTap: onTap,
        child: Container(
          decoration: BoxDecorationApp.decorationCard.copyWith(color: _selectColor),
          height: 115,
          margin: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SvgPicture.asset(iconPath),
              Text(title, style: ApplicationTypography.segoeBold(12, ApplicationColors.darkGray)),
              FittedBox(
                fit: BoxFit.cover,
                child: Text(
                  value,
                  style: ApplicationTypography.segoeSemiBold(24, colorValue),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
