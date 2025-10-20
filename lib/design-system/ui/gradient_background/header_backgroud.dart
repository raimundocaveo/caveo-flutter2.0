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
  final Widget title;
  final String? description;
  final IconData? icon;
  final VoidCallback? onBackPressed;
  final bool withGradient;
  final Color? backgroundColor;
  final PaddingSize paddingSize;
  final Color? descriptionColor;
  final Color? iconColor;

  const HeaderBackground({
    super.key,
    required this.title,
    this.description,
    this.icon,
    this.onBackPressed,
    this.withGradient = true,
    this.backgroundColor,
    this.paddingSize = PaddingSize.large,
    this.descriptionColor,
    this.iconColor,
  });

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
          title,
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
