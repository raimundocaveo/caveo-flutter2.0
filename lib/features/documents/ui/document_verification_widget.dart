import 'package:flutter/material.dart';

import 'document_verification_step_list_widget.dart';
import 'documents_list_widget.dart';

class DocumentVerificationWidget extends StatelessWidget {
  const DocumentVerificationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const DocumentsListWidget(),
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
              DocumentVerificationStepListWidget(),
            ],
          ),
        )
      ],
    );
  }
}
