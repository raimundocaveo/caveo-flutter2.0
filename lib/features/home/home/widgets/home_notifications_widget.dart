import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:flutter_svg/svg.dart';
import '../../../../design-system/tokens.dart';
import '../../../../support/utils/constants.dart';
import '../home_view.dart';

class HomeNotificationsWidget extends StatelessWidget {
  final HomeViewModelProtocol viewModel;
  const HomeNotificationsWidget({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return badges.Badge(
      showBadge: viewModel.totalNotificationsUnread > 0,
      position: badges.BadgePosition.topEnd(top: 2, end: 6),
      badgeContent: Text(
        viewModel.totalNotificationsUnread.toString(),
        style: Tokens.typography.caption01Regular.copyWith(
          color: Colors.white,
        ),
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        onPressed: viewModel.didTapNotifactions,
        icon: SvgPicture.asset(
          Constants.icBellPath,
          height: Tokens.spacing.s20,
        ),
      ),
    );
  }
}
