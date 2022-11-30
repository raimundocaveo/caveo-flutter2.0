import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class HelperButton extends StatelessWidget {
  final String label;
  final Function()? onTap;

  const HelperButton({super.key, this.onTap, required this.label});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        fixedSize: const Size.fromHeight(30),
        foregroundColor: ApplicationColors.baseBlue01,
        textStyle: ApplicationTypography.segoeSemiBoldDarkGray(17),
        backgroundColor: ApplicationColors.waterGray02,
        side: const BorderSide(color: ApplicationColors.lightGrey80),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
      ),
      child: Row(
        children: [
          const Icon(
            FontAwesomeIcons.circleInfo,
            color: ApplicationColors.gray,
            size: 15,
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: ApplicationTypography.segoeSemiBoldDarkGray(14),
          ),
        ],
      ),
    );
  }
}
