import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class ListTileSwitch extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isLoading;
  final bool switchValue;
  final IconData leadingIcon;
  final VoidCallback onTap;
  final void Function(bool?) onChangedSwitch;

  const ListTileSwitch({
    super.key,
    required this.onTap,
    required this.title,
    required this.subtitle,
    required this.isLoading,
    required this.switchValue,
    required this.leadingIcon,
    required this.onChangedSwitch,
  });

  Widget get _trailingWidget {
    if (isLoading) {
      return LoadingAnimationWidget.discreteCircle(
        size: 30,
        key: const Key(Constants.loadingWidgetKey),
        color: ApplicationColors.blueCircleAvatar,
      );
    }

    return Switch(
      value: switchValue,
      key: const Key(Constants.switchWidgetKey),
      onChanged: onChangedSwitch,
      activeThumbColor: ApplicationColors.baseBlue01,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            leadingIcon,
            size: 20,
            color: ApplicationColors.greyDown,
          ),
        ],
      ),
      title: Text(
        title,
        style: AppFonts.golosTextSemiBold(
          14,
          AppColors.darkGrey,
        ),
      ),
      subtitle: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Text(
              subtitle,
              style: AppFonts.golosTextRegular(
                12,
                AppColors.darkGrey,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              FontAwesomeIcons.circleInfo,
              size: 12,
              color: ApplicationColors.blackColor,
            ),
          ],
        ),
      ),
      trailing: SizedBox(
        width: 40,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: _trailingWidget,
        ),
      ),
    );
  }
}
