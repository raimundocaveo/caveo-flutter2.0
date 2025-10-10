import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';

class PermissionsDescription extends StatelessWidget {
  const PermissionsDescription({
    super.key,
    required this.description,
    this.linkText = 'Saiba mais',
    this.onLinkTap,
  });

  final String description;
  final String linkText;
  final VoidCallback? onLinkTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: description,
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.neutralDark.s500,
                  ),
                ),
                // This text span is now a clickable link with generic callback
                TextSpan(
                  text: linkText,
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.brandGreen.s500,
                  ),
                  recognizer: TapGestureRecognizer()..onTap = onLinkTap,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
