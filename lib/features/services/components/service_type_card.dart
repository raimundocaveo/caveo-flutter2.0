import 'package:flutter/material.dart';

import '../../../../../support/styles/app_colors.dart';
import '../../../../../support/styles/app_fonts.dart';
import '../../../../../support/utils/svg_viewer.dart';

class ServiceTypeCard extends StatelessWidget {
  final String icon;
  final String title;

  void Function()? onTap;

  ServiceTypeCard({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      height: 56,
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(color: Colors.black12),
          ),
          padding: EdgeInsets.zero,
        ),
        onPressed: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 8,
          ),
          child: Row(
            children: [
              Container(
                margin: const EdgeInsets.only(right: 8),
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: SvgViewer(
                    assetPath: icon,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  title,
                  style: AppFonts.golosTextMedium(
                    14,
                    AppColors.darkGrey04,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: AppColors.darkerGrey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
