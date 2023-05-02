import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';

class MenuItem extends StatelessWidget {
  final String label;
  final String iconPath;
  final void Function()? onTap;

  const MenuItem({super.key, required this.label, required this.iconPath, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        label,
        style: AppFonts.golosTextRegular(14, AppColors.white),
      ),
      trailing: const Icon(
        Icons.keyboard_arrow_right,
        size: 20,
        color: ApplicationColors.white,
      ),
      leading: SvgPicture.asset(iconPath),
      onTap: onTap,
    );
  }
}
