import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';

class PermissionsTrayDescription extends StatelessWidget {
  const PermissionsTrayDescription({
    super.key,
    required this.firstText,
    required this.secondText,
    required this.thirdText,
  });

  final String firstText;
  final String secondText;
  final String thirdText;

  @override
  Widget build(BuildContext context) {
    final defaultStyle = Tokens.typography.paragraph01Regular.copyWith(
      color: Tokens.colors.neutralDark.s500,
    );
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: firstText,
            style: defaultStyle,
          ),
          TextSpan(
            text: secondText,
            style: Tokens.typography.paragraph01Bold.copyWith(
              color: Tokens.colors.neutralDark.s500,
            ),
          ),
          TextSpan(
            text: thirdText,
            style: defaultStyle,
          ),
        ],
      ),
    );
  }
}
