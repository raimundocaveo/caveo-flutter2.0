import 'package:flutter/material.dart';

import 'personal_document_verification_step_widget.dart';

class PersonalDocumentVerificationStepListWidget extends StatelessWidget {
  const PersonalDocumentVerificationStepListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Não esqueça de verificar se:'),
        SizedBox(height: 12),
        Column(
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
