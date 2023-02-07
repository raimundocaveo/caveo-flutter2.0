import 'package:flutter/material.dart';

import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';

class MenuItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final void Function()? onTap;

  const MenuItem({super.key, required this.label, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        label,
        style: ApplicationTypography.segoeRegular(14, ApplicationColors.white),
      ),
      trailing: const Icon(
        Icons.keyboard_arrow_right,
        size: 20,
        color: ApplicationColors.white,
      ),
      leading: Icon(
        icon,
        size: 20,
        color: ApplicationColors.white,
      ),
      onTap: onTap,
    );
  }
}
