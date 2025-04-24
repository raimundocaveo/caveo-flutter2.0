import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';

class FaceRecognitionStepWidget extends StatelessWidget {
  const FaceRecognitionStepWidget({
    super.key,
    required this.iconPath,
    required this.title,
  });

  final String title;
  final IconData iconPath;

  @override
  Widget build(BuildContext context) {
    return Flex(direction: Axis.horizontal, children: [
      Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Tokens.colors.neutral.s900,
          shape: BoxShape.circle,
        ),
        child: Icon(iconPath, color: Tokens.colors.neutral.s500),
      ),
      const SizedBox(width: 16),
      Flexible(
        child: Text(
          softWrap: true,
          title,
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutral.s900,
          ),
        ),
      )
    ]);
  }
}
