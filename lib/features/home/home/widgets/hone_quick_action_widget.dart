import 'package:flutter/material.dart';

import 'home_hide_data_widget.dart';
import 'home_notifications_widget.dart';
import 'home_user_profile.dart';

class HeaderQuickActions extends StatelessWidget {
  const HeaderQuickActions({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: HomeUserProfile(
              title: 'Oi, ',
              subtitle: 'Ana!',
              avatarLink: '',
              isLoading: false,
              onTap: () => {}),
        ),
        const Row(
          children: [HomeHideDataWidget(), HomeNotificationsWidget()],
        )
      ],
    );
  }
}
