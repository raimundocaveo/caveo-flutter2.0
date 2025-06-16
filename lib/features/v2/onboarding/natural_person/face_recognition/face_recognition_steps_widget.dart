import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';
import 'face_recognition_step_widget.dart';

class FaceRecognitionStepsWidget extends StatelessWidget {
  const FaceRecognitionStepsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Tokens.colors.lightBackground.s500,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Flex(
        direction: Axis.vertical,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Para garantir que o reconhecimento vai dar certo:',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutralDark.s700,
            ),
          ),
          const SizedBox(height: 12),
          const FaceRecognitionStepWidget(
            iconPath: Icons.person_outline,
            title: 'Garanta que seu rosto esteja iluminado;',
          ),
          const SizedBox(height: 12),
          const FaceRecognitionStepWidget(
            iconPath: Icons.sentiment_very_satisfied_rounded,
            title: 'Retire bonés, chapéus ou óculos;',
          ),
          const SizedBox(height: 12),
          const FaceRecognitionStepWidget(
            iconPath: Icons.face,
            title: 'Enquadre seu rosto na moldura até ficar azul.',
          ),
        ],
      ),
    );
  }
}
