import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/constants.dart';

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
      activeColor: ApplicationColors.greenMainButton02,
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
            color: ApplicationColors.white,
          ),
        ],
      ),
      title: Text(
        title,
        style: ApplicationTypography.segoeRegularShadow(
          16,
          ApplicationColors.white,
        ),
      ),
      subtitle: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Text(
              subtitle,
              style: ApplicationTypography.segoeRegularShadow(
                12,
                ApplicationColors.lightBlue,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              FontAwesomeIcons.circleInfo,
              size: 12,
              color: ApplicationColors.white,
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
