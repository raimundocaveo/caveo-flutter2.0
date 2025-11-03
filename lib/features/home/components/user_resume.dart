import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';

class UserResume extends StatelessWidget {
  final String title;
  final bool isLoading;
  final String subtitle;
  final String avatarLink;
  final VoidCallback onTap;

  const UserResume({
    super.key,
    required this.title,
    required this.subtitle,
    required this.avatarLink,
    required this.isLoading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundImage: isLoading
                ? null
                : avatarLink.isNotEmpty
                    ? CachedNetworkImageProvider(avatarLink)
                    : null,
          ),
          const SizedBox(width: 12),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppFonts.golosTextSemiBold(18, AppColors.white),
              ).placeholder(isLoading: isLoading, height: 20),
              const SizedBox(height: 4),
              Text(
                subtitle,
                overflow: TextOverflow.ellipsis,
                style: AppFonts.golosTextSemiBold(
                  12,
                  AppColors.lightBlue.withAlpha(153), // 0.6 * 255 = 153
                ),
              ).placeholder(isLoading: isLoading, height: 20)
            ],
          ),
        ],
      ),
    );
  }
}
