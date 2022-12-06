import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class HelperButton extends StatelessWidget {
  final String label;
  final void Function()? onTap;

  const HelperButton({super.key, this.onTap, required this.label});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        height: 56,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            stops: [0.5, 1.0],
            end: Alignment.topRight,
            begin: Alignment.bottomLeft,
            colors: [
              ApplicationColors.greenMainButton01,
              ApplicationColors.greenMainButton02,
            ],
          ),
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const Icon(
              FontAwesomeIcons.fileCirclePlus,
              color: Colors.white,
            ),
            Text(
              label,
              style: ApplicationTypography.poppinsRegular(16, ApplicationColors.white),
            ),
            const Icon(
              FontAwesomeIcons.arrowRight,
              color: Colors.white,
            )
          ],
        ),
      ),
    );
  }
}
