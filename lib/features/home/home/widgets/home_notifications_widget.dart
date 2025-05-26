import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:flutter_svg/svg.dart';
import '../../../../design-system/tokens.dart';
import '../../../../support/utils/constants.dart';

class HomeNotificationsWidget extends StatelessWidget {
  const HomeNotificationsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return badges.Badge(
      showBadge: false,
      position: badges.BadgePosition.topEnd(top: 2, end: 6),
      badgeContent: Text(
        '1',
        style: Tokens.typography.caption01Regular.copyWith(
          color: Colors.white,
        ),
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        onPressed: () {},
        icon: SvgPicture.asset(
          Constants.icBellPath,
          height: 20,
        ),
      ),
    );
  }
}
