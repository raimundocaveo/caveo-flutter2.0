import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/decorations/box_decorations.dart';

class HelperButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final void Function()? onTap;

  const HelperButton({super.key, this.onTap, required this.label, this.icon});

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
            Icon(
              icon ?? FontAwesomeIcons.paperclip,
              color: Colors.white,
            ),
            Text(
              label,
              style: AppFonts.golosTextRegular(16, AppColors.white),
            ),
            const Icon(
              FontAwesomeIcons.chevronRight,
              color: Colors.white,
              size: 16,
            )
          ],
        ),
      ),
    );
  }
}
