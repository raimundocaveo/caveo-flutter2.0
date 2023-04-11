import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';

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
            backgroundImage: isLoading ? null : CachedNetworkImageProvider(avatarLink),
          ),
          const SizedBox(width: 12),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: ApplicationTypography.poppinsSemiBold(18, ApplicationColors.white),
              ).placeholder(isLoading: isLoading, height: 20),
              const SizedBox(height: 4),
              Text(
                subtitle,
                overflow: TextOverflow.ellipsis,
                style: ApplicationTypography.poppinsSemiBold(
                  12,
                  ApplicationColors.lightBlue.withOpacity(0.6),
                ),
              ).placeholder(isLoading: isLoading, height: 20)
            ],
          ),
        ],
      ),
    );
  }
}
