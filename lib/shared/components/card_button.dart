import 'package:flutter/material.dart';

import '../../design-system/tokens.dart';
import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/styles/application_colors.dart';
import '../utils/string_utils.dart';

class CardButton extends StatelessWidget {
  final Widget? icon;
  final bool isTaxes;
  final bool borderless;
  final Widget? trailing;
  final String? labelText;
  final Function()? onPressed;
  final String? subtitleText;
  final Color? subtitleColor;
  final Decoration? iconDecoration;

  const CardButton({
    super.key,
    this.icon,
    this.trailing,
    this.labelText,
    this.onPressed,
    this.subtitleText,
    this.subtitleColor,
    this.iconDecoration,
    this.isTaxes = false,
    this.borderless = false,
  });

  Color get _backgroundColor {
    if (isTaxes == true) {
      return ApplicationColors.transparent;
    }
    return ApplicationColors.backgroundColor;
  }

  RoundedRectangleBorder? get _getborderless {
    if (borderless == true) {
      return null;
    }
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.0),
      side: const BorderSide(color: Colors.black12),
    );
  }

  Widget get _buildTrailing {
    if (trailing == null) {
      return const Icon(
        Icons.chevron_right,
        size: 24.0,
        color: ApplicationColors.black66,
      );
    }
    return trailing!;
  }

  Widget get _buildSubtitle {
    if (subtitleText != null) {
      return Text(
        subtitleText!,
        overflow: TextOverflow.ellipsis,
        style: AppFonts.golosTextMedium(
          12,
          subtitleColor ?? Tokens.colors.brand.s700,
        ),
      );
    }
    return Container();
  }

  Widget? get _icon {
    if (icon != null) return icon;

    return Text(
      StringUtils.getMonthInitials(labelText ?? ''),
      style: AppFonts.golosTextSemiBold(14, AppColors.baseBlue01),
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
        onPressed: onPressed!,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 8.0,
            horizontal: 8.0,
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.lightBlue.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(child: _icon),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        labelText ?? '',
                        overflow: TextOverflow.ellipsis,
                        style: AppFonts.golosTextMedium(14, AppColors.black),
                      ),
                      const SizedBox(height: 4),
                      _buildSubtitle,
                    ],
                  ),
                ),
              ),
              _buildTrailing,
            ],
          ),
        ),
      ),
    );
  }
}
