import 'package:caveo/shared/utils/app_text_styles.dart';
import 'package:flutter/material.dart';

import '../../support/styles/colors/application_colors.dart';
import '../utils/string_utils.dart';

class CardButton extends StatelessWidget {
  final Widget icon;
  final bool isTaxes;
  final bool borderless;
  final Widget trailing;
  final String labelText;
  final Function onPressed;
  final String subtitleText;
  final Decoration iconDecoration;

  const CardButton({
    Key key,
    this.icon,
    this.trailing,
    this.labelText,
    this.onPressed,
    this.subtitleText,
    this.iconDecoration,
    this.isTaxes = false,
    this.borderless = false,
  }) : super(key: key);

  Color get _backgroundColor {
    if (isTaxes == true) {
      return ApplicationColors.transparent;
    }
    return ApplicationColors.backgroundColor;
  }

  RoundedRectangleBorder get _getborderless {
    if (borderless == true) {
      return null;
    }
    return RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0), side: const BorderSide(color: Colors.black12));
  }

  Widget get _buildTrailing {
    if (trailing == null) {
      return const Icon(
        Icons.chevron_right,
        size: 24.0,
        color: ApplicationColors.black66,
      );
    }
    return trailing;
  }

  Decoration get _decorationIcon {
    if (iconDecoration == null) {
      BoxDecoration(color: ApplicationColors.backgroundAppBarDefault, borderRadius: BorderRadius.circular(8.0));
    }
    return iconDecoration;
  }

  Widget get _icon {
    if (icon != null) return icon;

    return Text(
      StringUtils.getMonthInitials(labelText),
      style: TextStyles.mesIcon,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58.0,
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      child: TextButton(
        style: TextButton.styleFrom(
          shape: _getborderless,
          padding: EdgeInsets.zero,
          backgroundColor: _backgroundColor,
        ),
        onPressed: onPressed,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 8.0,
            horizontal: 8.0,
          ),
          child: Row(
            children: [
              Container(
                width: 40.0,
                height: 40.0,
                child: Center(child: _icon),
                decoration: _decorationIcon,
              ),
              Expanded(
                child: _buildContent(context),
              ),
              _buildTrailing,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    List<Widget> children = [];

    if (labelText != null) {
      children.add(
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Text(labelText, style: TextStyles.cardButtonLabelText),
        ),
      );
    }

    if (subtitleText != null) {
      children.add(const Spacer());
      children.add(
        Padding(
          child: Text(
            subtitleText,
            overflow: TextOverflow.ellipsis,
            style: TextStyles.cardButtonSubtitleText,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
        ),
      );
    }

    return Column(
      children: children,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceAround,
    );
  }
}
