import 'package:flutter/material.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';

class NotificationBubble extends StatelessWidget {
  final String message;
  final String title;

  const NotificationBubble({
    super.key,
    required this.message,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 36, bottom: 4), 
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: AppColors.notificationBubble,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppFonts.golosTextMedium(14, AppColors.baseGrey),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message,
                    style: AppFonts.golosTextRegular(14, AppColors.baseGrey),
                  )
                ],
              ),
            )
          ),
          SizedBox(
            width: 32,
            height: 32,
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle, 
                color: AppColors.white,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withAlpha(25), // 0.1 * 255 = 25.5
                    blurRadius: 6,
                    offset: const Offset(0, 6),
                  ),
                ],
              ), 
              child: const Padding(
                padding: EdgeInsets.all(8), 
                child: SvgViewer(
                  assetPath: Constants.icCaveoLogoPath,
                  width: 20,
                  height: 20,
                  color: AppColors.green,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
