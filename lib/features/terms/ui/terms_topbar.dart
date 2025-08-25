import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/gradient_background/gradient_background.dart';
import '../../../support/components/gradient_text.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';

class TermsTopBar extends StatelessWidget {
  const TermsTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      color: Tokens.colors.darkBackground.s500,
      child: GradientBackground(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            Tokens.spacing.s20,
            topPadding + 104,
            Tokens.spacing.s20,
            Tokens.spacing.s28,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                width: 32,
                child: SvgViewer(
                  width: 32,
                  assetPath: Constants.icCaveoSmilePath,
                ),
              ),
              SizedBox(height: Tokens.spacing.s12),
              Text(
                'Aceite os termos e condições',
                style: Tokens.typography.display01SemiBold.copyWith(
                  color: Tokens.colors.neutralDark.s50,
                ),
              ),
              Row(
                children: [
                  Text(
                    'para ',
                    style: Tokens.typography.display01SemiBold.copyWith(
                      color: Tokens.colors.neutralDark.s50,
                    ),
                  ),
                  GradientText(
                    'prosseguir.',
                    style: Tokens.typography.display01SemiBold.copyWith(
                      color: Tokens.colors.neutralDark.s50,
                    ),
                    gradient: LinearGradient(
                      colors: [
                        Tokens.colors.brandGreen.s500,
                        Tokens.colors.digitalBlue.s500,
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
