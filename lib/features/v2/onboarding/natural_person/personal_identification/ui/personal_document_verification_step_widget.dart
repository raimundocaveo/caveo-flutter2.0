import 'package:flutter/material.dart';

import '../../../../../../design-system/tokens.dart';

class PersonalDocumentVerificationStepWidget extends StatelessWidget {
  const PersonalDocumentVerificationStepWidget(
      {super.key, required this.iconPath, required this.title});

  final String title;
  final IconData iconPath;

  @override
  Widget build(BuildContext context) {
    return Flex(direction: Axis.horizontal, children: [
      Container(
        padding: const EdgeInsets.all(4),
        decoration: const BoxDecoration(
          color: Color(0xFFF3F4F6),
          shape: BoxShape.circle,
        ),
        child: Icon(iconPath, color: const Color(0xFF6B7280)),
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
