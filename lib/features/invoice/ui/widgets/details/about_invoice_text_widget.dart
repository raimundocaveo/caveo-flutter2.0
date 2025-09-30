import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';

class AboutInvoiceTextWidget extends StatelessWidget {
  final String text;
  const AboutInvoiceTextWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Text(
        text,
        style: Tokens.typography.paragraph01Regular.copyWith(
          color: Tokens.colors.darkBackground.s500,
        ),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
