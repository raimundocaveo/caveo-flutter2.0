import 'package:flutter/material.dart';

import '../../../../../../../design-system/tokens.dart';
import '../../../../../../../design-system/ui/gradient_background/gradient_background.dart';
import '../../../../../../../support/utils/constants.dart';
import '../../../../../../../support/utils/svg_viewer.dart';

class DigitalCertificateScheduledTopBar extends StatelessWidget {
  const DigitalCertificateScheduledTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      color: Tokens.colors.darkBackground.s500, // Solid dark background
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
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(
                  Icons.close,
                  color: Tokens.colors.neutralLight.s500,
                ),
              ),
              SizedBox(height: Tokens.spacing.s56),
              const SvgViewer(
                width: 32,
                assetPath: Constants.icCaveoSmilePath,
              ),
              SizedBox(height: Tokens.spacing.s16),
              Text(
                'Certificado digital agendado com sucesso!',
                style: Tokens.typography.display01SemiBold.copyWith(
                  color: Tokens.colors.neutralDark.s50,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
