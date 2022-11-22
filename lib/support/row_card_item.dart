import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'styles/application_colors.dart';
import 'styles/application_typography.dart';
import 'styles/decorations/box_decorations.dart';

class RowCardItem extends StatelessWidget {
  final String title;
  final String value;
  final String iconPath;
  final Color colorValue;

  const RowCardItem({
    super.key,
    required this.title,
    required this.value,
    required this.iconPath,
    required this.colorValue,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecorationApp.decorationCard,
        height: 115,
        margin: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SvgPicture.asset(iconPath),
            Text(title, style: ApplicationTypography.segoeBold(12, ApplicationColors.darkGray)),
            Text('R\$ $value', style: ApplicationTypography.segoeSemiBold(24, colorValue)),
          ],
        ),
      ),
    );
  }
}
