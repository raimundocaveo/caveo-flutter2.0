import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';

class DocumentSection extends StatelessWidget {
  final String title;
  const DocumentSection({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      color: ApplicationColors.whiteAlpha,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.only(left: 26),
          child: Text(
            title,
            style: AppFonts.golosTextSemiBold(
              16,
              AppColors.blackColor,
            ),
          ),
        ),
      ),
    );
  }
}
