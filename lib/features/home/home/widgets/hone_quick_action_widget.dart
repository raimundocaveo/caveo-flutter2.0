import 'package:flutter/material.dart';
import 'home_user_profile.dart';

class HeaderQuickActions extends StatelessWidget {
  final String? userName;
  final String? avatarLink;
  final VoidCallback onTapMenu;
  final List<Widget> actions;

  const HeaderQuickActions({
    super.key,
    this.userName,
    this.avatarLink,
    required this.onTapMenu,
    required this.actions,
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
        Row(
          children: actions,
        )
      ],
    );
  }
}
