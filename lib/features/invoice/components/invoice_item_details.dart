import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/svg_viewer.dart';

class InvoiceItemDetails extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String iconPath;
  final Color subtitleColor;
  final double opacity;
  final bool isDuplicate;

  final VoidCallback? onTap;

  const InvoiceItemDetails({
    super.key,
    this.onTap,
    this.subtitle,
    this.isDuplicate = false,
    this.opacity = 1,
    this.subtitleColor = AppColors.darkGrey,
    required this.title,
    required this.iconPath,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Opacity(
        opacity: opacity,
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  SvgViewer(
                    height: 24,
                    assetPath: iconPath,
                    colorFilter: const ColorFilter.mode(AppColors.grey, BlendMode.srcIn),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    title,
                    style: AppFonts.golosTextRegular(14, AppColors.grey),
                  ),
                ],
              ),
            ),
            Expanded(
              child: InkWell(
                onTap: isDuplicate ? onTap : null,
                child: Text(
                  subtitle ?? '',
                  maxLines: 2,
                  textAlign: TextAlign.right,
                  style: AppFonts.golosTextRegular(16, subtitleColor),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
