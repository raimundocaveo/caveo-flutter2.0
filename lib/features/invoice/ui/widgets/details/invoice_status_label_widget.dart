import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';

class InvoiceStatusLabelWidget extends StatelessWidget {
  const InvoiceStatusLabelWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Tokens.spacing.s16,
        vertical: Tokens.spacing.s4,
      ),
      decoration: BoxDecoration(
        color: Tokens.colors.lightBackground.s50,
        borderRadius: BorderRadius.circular(Tokens.spacing.s80),
      ),
      child: Text(
        'Agendada',
        style: Tokens.typography.paragraph01Medium.copyWith(
          color: Tokens.colors.darkBackground.s500,
        ),
      ),
    );
  }
}
