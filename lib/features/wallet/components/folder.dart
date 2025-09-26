import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';

class Folder extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const Folder({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      minLeadingWidth: 20,
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 24),
      leading: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children:  [
          SvgViewer(
            assetPath: Constants.icFolderPath,
            height: 20,
          )
        ],
      ),
      title: Text(
        title,
        style: AppFonts.golosTextRegular(14, AppColors.grey),
      ),
    );
  }
}
