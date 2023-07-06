import 'package:flutter/material.dart';

import '../../../../support/extensions/string_validations.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/svg_viewer.dart';

class ServiceReviewItem extends StatelessWidget {
  final String title;
  final String? iconPath;
  final String? content;
  final String? color;
  final IconData? iconData;

  const ServiceReviewItem({
    super.key,
    required this.title,
    this.iconPath,
    this.iconData,
    this.content,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    if (content.isNullOrEmpty() && color.isNullOrEmpty()) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(top: 32),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Row(
            children: [
              _icon,
              const SizedBox(width: 20),
              SizedBox(
                width: constraints.maxWidth - 50,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppFonts.golosTextRegular(14, AppColors.darkGrey),
                    ),
                    const SizedBox(height: 4),
                    _content,
                  ],
                ),
              )
            ],
          );
        },
      ),
    );
  }

  Widget get _icon {
    dynamic icon = iconData;
    if (icon != null) {
      return Icon(
        icon,
        size: 24,
        color: AppColors.blueHight,
      );
    }

    icon = iconPath;
    if (icon != null) {
      return SvgViewer(
        height: 24,
        assetPath: icon,
        colorFilter: const ColorFilter.mode(
          AppColors.baseBlue01,
          BlendMode.srcIn,
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget get _content {
    final contentText = content;
    if (contentText != null) {
      return Text(
        maxLines: 1,
        softWrap: false,
        overflow: TextOverflow.ellipsis,
        contentText,
        style: AppFonts.golosTextRegular(12, AppColors.grey),
      );
    }

    return Container(
      width: 80,
      height: 30,
      decoration: BoxDecoration(
        color: Color(int.parse(color!)),
        borderRadius: const BorderRadius.all(
          Radius.circular(10),
        ),
      ),
    );
  }
}
