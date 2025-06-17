import 'package:flutter/material.dart';

import '../../../../../../design-system/tokens.dart';
import 'personal_document_verification_step_widget.dart';

class PersonalDocumentVerificationStepListWidget extends StatelessWidget {
  const PersonalDocumentVerificationStepListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Não esqueça de verificar se:',
          style: Tokens.typography.paragraph01Regular
              .copyWith(color: Tokens.colors.neutralDark.s500),
        ),
        const SizedBox(height: 12),
        const Column(
          children: [
            PersonalDocumentVerificationStepWidget(
                iconPath: Icons.person_outline,
                title: 'O documento percente a você;'),
            SizedBox(height: 12),
            PersonalDocumentVerificationStepWidget(
                iconPath: Icons.date_range_outlined,
                title: 'Está dentro da validade;'),
            SizedBox(height: 12),
            PersonalDocumentVerificationStepWidget(
                iconPath: Icons.visibility_outlined,
                title: 'Os dados estão legíveis;'),
            SizedBox(height: 12),
            PersonalDocumentVerificationStepWidget(
                iconPath: Icons.flare_outlined,
                title: 'A foto não está tremida ou com pouca iluminação.')
          ],
        )
      ],
    );
  }
}
