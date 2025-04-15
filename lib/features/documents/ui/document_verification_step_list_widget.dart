import 'package:flutter/material.dart';

import 'document_verification_step_widget.dart';

class DocumentVerificationStepListWidget extends StatelessWidget {
  const DocumentVerificationStepListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Não esqueça de verificar se:'),
        SizedBox(height: 12),
        Column(
          children: [
            DocumentVerificationStepWidget(
                iconPath: Icons.person_outline,
                title: 'O documento percente a você'),
            SizedBox(height: 12),
            DocumentVerificationStepWidget(
                iconPath: Icons.date_range_outlined,
                title: 'Se não passou da data de validade'),
            SizedBox(height: 12),
            DocumentVerificationStepWidget(
                iconPath: Icons.visibility_outlined,
                title: 'Os dados saiam legíveis'),
            SizedBox(height: 12),
            DocumentVerificationStepWidget(
                iconPath: Icons.flare_outlined,
                title:
                    'Se for foto, que não esteja tremida ou com uma iluminação ruim')
          ],
        )
      ],
    );
  }
}
