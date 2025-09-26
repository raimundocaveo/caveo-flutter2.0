import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/application_colors.dart';

class FlatButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const FlatButton({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {

    return InkWell(
      onTap: onTap,
      child: Container(
        height: MediaQuery.of(context).textScaler.scale(1.0) * 50,
        decoration: BoxDecoration(
          color: ApplicationColors.blue.withOpacity(0.1),
          borderRadius: const BorderRadius.all(
            Radius.circular(8),
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: AppFonts.golosTextMedium(18, AppColors.baseBlue01),
          ),
        ),
      ),
    );
  }
}
