import 'package:flutter/material.dart';

import 'home_hide_data_widget.dart';
import 'home_notifications_widget.dart';
import 'home_user_profile.dart';

class HeaderQuickActions extends StatelessWidget {
  final String? userName;
  final String? avatarLink;
  final VoidCallback onTapMenu;

  const HeaderQuickActions({
    super.key,
    this.userName,
    this.avatarLink,
    required this.onTapMenu,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: HomeUserProfile(
            title: 'Oi, ',
            subtitle: userName,
            avatarLink: avatarLink,
            onTap: onTapMenu,
          ),
        ),
        const Row(
          children: [HomeHideDataWidget(), HomeNotificationsWidget()],
        )
      ],
    );
  }
}
