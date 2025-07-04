import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/gradient_background/gradient_background.dart';
import '../../../../../support/utils/constants.dart';
import '../../../../../support/utils/svg_viewer.dart';

class DigitalCertificatePersonalScaffoldTopBarWidget extends StatelessWidget {
  final String title;
  final String? description;
  final IconData? iconPath;
  final VoidCallback? onBackPressed;

  const DigitalCertificatePersonalScaffoldTopBarWidget({
    super.key,
    required this.title,
    this.description,
    this.iconPath,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      color: Tokens.colors.darkBackground.s500,
      child: GradientBackground(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            Tokens.spacing.s20,
            topPadding + Tokens.spacing.s12,
            Tokens.spacing.s20,
            Tokens.spacing.s28,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (iconPath != null) ...[
                GestureDetector(
                  onTap: onBackPressed,
                  child: Icon(
                    iconPath,
                    color: Tokens.colors.neutralLight.s500,
                  ),
                ),
              ],
              SizedBox(height: Tokens.spacing.s56),
              const SvgViewer(
                width: 32,
                assetPath: Constants.icCaveoSmilePath,
              ),
              SizedBox(height: Tokens.spacing.s16),
              Text(
                title,
                style: Tokens.typography.display01SemiBold.copyWith(
                  color: Tokens.colors.neutralDark.s50,
                ),
              ),
              if (description != null)...[
                SizedBox(height: Tokens.spacing.s12),
                Text(
                  description!,
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.neutralLight.s600,
                  ),
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}
