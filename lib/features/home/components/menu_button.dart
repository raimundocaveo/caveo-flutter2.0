import 'package:flutter/material.dart';
import '../../../support/extensions/general_extensions.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/svg_viewer.dart';

class MenuButton extends StatelessWidget {
  final String label;
  final String iconPath;
  final VoidCallback onTap;
  final int? notifications;

  const MenuButton({
    super.key,
    this.notifications,
    required this.label,
    required this.onTap,
    required this.iconPath,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding:
              const EdgeInsets.only(top: 6), // Extra space for notification
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Material(
                color: Colors.transparent,
                shape: const CircleBorder(),
                child: InkWell(
                  onTap: onTap,
                  customBorder: const CircleBorder(),
                  splashColor: AppColors.baseGrayWithOpactity,
                  child: Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: AppColors.white01,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.blueBorder,
                      ),
                    ),
                    child: Center(
                      child: SvgViewer(
                        assetPath:
                            iconPath, // Corrected to use provided iconPath
                        height: 24,
                        color: AppColors.baseGrey,
                      ),
                    ),
                  ),
                ),
              ),
              if (notifications.isNotNull() && notifications! > 0)
                Positioned(
                  top: -6, // Adjusted positioning
                  right: -6, // Adjusted positioning
                  child: Container(
                    width: 24, // Increased size for better visibility
                    height: 24, // Increased size for better visibility
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        notifications.toString(),
                        style: AppFonts.golosTextMedium(12, AppColors.white),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: 75, // Set maximum width to match the icon container
          child: Text(
            label,
            style: AppFonts.golosTextRegular(10, AppColors.baseGrey),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
