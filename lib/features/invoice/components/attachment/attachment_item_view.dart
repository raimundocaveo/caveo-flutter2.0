import 'package:flutter/cupertino.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

class AttachmentItemView extends StatelessWidget {
  final VoidCallback onTap;
  final String iconPath;
  final String label;

  const AttachmentItemView({
    super.key,
    required this.onTap,
    required this.iconPath,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.whiteAlpha,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Image(
              fit: BoxFit.scaleDown,
              image: AssetImage(iconPath),
            ),
          ),
          const SizedBox(height: 8),
          Text(label, style: AppFonts.golosTextMedium(14, AppColors.grey02)),
        ],
      ),
    );
  }
}
