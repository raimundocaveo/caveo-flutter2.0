import 'package:flutter/material.dart';

import '../../../../support/styles/application_colors.dart';
import '../../../design-system/tokens.dart';

class AuthPageTitle extends StatelessWidget {
  const AuthPageTitle({
    super.key,
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
            text: TextSpan(
          text: title,
          style: Tokens.typography.display01Bold
              .copyWith(color: Tokens.colors.neutral.s900),
        )),
        const SizedBox(height: 8),
        RichText(
          text: TextSpan(
              style: Tokens.typography.paragraph01Regular
                  .copyWith(color: Tokens.colors.neutral.s500),
              text: description),
        )
      ],
    );
  }
}
