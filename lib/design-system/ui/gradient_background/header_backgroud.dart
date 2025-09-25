import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/gradient_background/gradient_background.dart';
import '../../../../../support/utils/constants.dart';
import '../../../../../support/utils/svg_viewer.dart';

enum PaddingSize {
  small,
  large,
}

class HeaderBackground extends StatelessWidget {
  final String? title;
  final String? description;
  final IconData? icon;
  final VoidCallback? onBackPressed;
  final bool withGradient;
  final Color? backgroundColor;
  final PaddingSize paddingSize;
  final Color? titleColor;
  final Color? descriptionColor;
  final Color? iconColor;
  final Widget? titleWidget;

  const HeaderBackground({
    super.key,
    this.title,
    this.description,
    this.icon,
    this.onBackPressed,
    this.withGradient = true,
    this.backgroundColor,
    this.paddingSize = PaddingSize.large,
    this.titleColor,
    this.descriptionColor,
    this.iconColor,
    this.titleWidget,
  }) :  assert(
         (title != null && titleWidget == null) || 
         (title == null && titleWidget != null),
         'Either title or titleWidget must be provided, but not both'
       );

  factory HeaderBackground.gradient({
    Key? key,
    required String title,
    String? description,
    IconData? icon,
    VoidCallback? onBackPressed,
  }) {
    return HeaderBackground(
      key: key,
      title: title,
      description: description,
      icon: icon,
      onBackPressed: onBackPressed,
      backgroundColor: Tokens.colors.darkBackground.s500,
      titleColor: Tokens.colors.neutralDark.s50,
      descriptionColor: Tokens.colors.neutralLight.s600,
      iconColor: Tokens.colors.neutralLight.s500,
    );
  }

  factory HeaderBackground.defaultStyle({
    Key? key,
    required String title,
    String? description,
    IconData? icon,
    VoidCallback? onBackPressed,
  }) {
    return HeaderBackground(
      key: key,
      title: title,
      description: description,
      icon: icon,
      onBackPressed: onBackPressed,
      withGradient: false,
      backgroundColor: Tokens.colors.lightBackground.s100,
      paddingSize: PaddingSize.small,
      titleColor: Tokens.colors.neutralDark.s500,
      descriptionColor: Tokens.colors.neutralDark.s600,
      iconColor: Tokens.colors.neutralDark.s500,
    );
  }

  double _getVerticalSpacing() {
    switch (paddingSize) {
      case PaddingSize.small:
        return Tokens.spacing.s40;
      case PaddingSize.large:
      default:
        return Tokens.spacing.s56;
    }
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    final content = Padding(
      padding: EdgeInsets.fromLTRB(
        Tokens.spacing.s20,
        topPadding + Tokens.spacing.s12,
        Tokens.spacing.s20,
        Tokens.spacing.s24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null)
            GestureDetector(
              onTap: onBackPressed,
              child: Icon(
                icon,
                color: iconColor,
              ),
            ),
          SizedBox(height: _getVerticalSpacing()),
          const SvgViewer(
            width: 32,
            assetPath: Constants.icCaveoSmilePath,
          ),
          SizedBox(height: Tokens.spacing.s12),
          titleWidget ?? Text(
            title!,
            style: Tokens.typography.display01SemiBold.copyWith(
              color: titleColor,
            ),
          ),
          if (description != null) ...[
            SizedBox(height: Tokens.spacing.s12),
            Text(
              description!,
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: descriptionColor,
              ),
            ),
          ]
        ],
      ),
    );

    return Container(
      width: double.infinity,
      color: backgroundColor,
      child: withGradient ? GradientBackground(child: content) : content,
    );
  }
}
