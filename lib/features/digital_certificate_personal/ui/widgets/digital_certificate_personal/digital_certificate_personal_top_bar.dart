import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../design-system/ui/gradient_background/gradient_background.dart';
import '../../../../../support/utils/constants.dart';
import '../../../../../support/utils/svg_viewer.dart';

class DigitalCertificatePersonalTopBar extends StatelessWidget {
  const DigitalCertificatePersonalTopBar({super.key});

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
                  Icons.arrow_back,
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
                'Agendamento do certificado digital Pessoa Física',
                style: Tokens.typography.display01SemiBold.copyWith(
                  color: Tokens.colors.neutralDark.s50,
                ),
              ),
              SizedBox(height: Tokens.spacing.s12),
              Text(
                'O certificado digital de pessoa física (e-CPF) é como uma identidade digital. Ele é necessário para abrir sua empresa.',
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutralLight.s600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
