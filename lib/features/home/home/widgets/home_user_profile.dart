import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';

class HomeUserProfile extends StatefulWidget {
  final String? title;
  final String? subtitle;
  final String? avatarLink;
  final VoidCallback onTap;

  const HomeUserProfile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.avatarLink,
    required this.onTap,
  });

  @override
  State<HomeUserProfile> createState() => _HomeUserProfileState();
}

class _HomeUserProfileState extends State<HomeUserProfile> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: widget.onTap,
          child: CircleAvatar(
            radius: Tokens.borderRadius.r16,
            backgroundImage: renderProfileImage(),
          ),
        ),
        SizedBox(width: Tokens.spacing.s12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${widget.title} ${widget.subtitle}',
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  CachedNetworkImageProvider? renderProfileImage() {
    return widget.avatarLink != null
        ? CachedNetworkImageProvider(widget.avatarLink!)
        : null;
  }
}
