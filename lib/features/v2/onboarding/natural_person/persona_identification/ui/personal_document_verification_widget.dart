import 'package:flutter/material.dart';

import 'personal_document_verification_step_list_widget.dart';
import 'personal_documents_list_widget.dart';

class PersonalDocumentVerificationWidget extends StatelessWidget {
  const PersonalDocumentVerificationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const PersonalDocumentsListWidget(),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF9FAFB),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.topLeft,
          child: const Column(
            children: [
              PersonalDocumentVerificationStepListWidget(),
            ],
          ),
        )
      ],
    );
  }
}
