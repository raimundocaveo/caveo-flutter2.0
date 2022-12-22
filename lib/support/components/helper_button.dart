import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';
import '../styles/decorations/box_decorations.dart';

class HelperButton extends StatelessWidget {
  final String label;
  final void Function()? onTap;

  const HelperButton({super.key, this.onTap, required this.label});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        height: 56,
        decoration: BoxDecorationApp.topBottomGradient(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const Icon(
              FontAwesomeIcons.solidMoneyBill1,
              color: Colors.white,
            ),
            Text(
              label,
              style: ApplicationTypography.poppinsRegular(16, ApplicationColors.white),
            ),
            const Icon(
              FontAwesomeIcons.chevronRight,
              color: Colors.white,
              size: 15,
            )
          ],
        ),
      ),
    );
  }
}
