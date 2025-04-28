import 'package:flutter/material.dart';

import '../../../../../../../../../design-system/tokens.dart';
import '../../../../../../../../../design-system/ui/bottom_sheet.dart';
import '../../../../../../../../../design-system/ui/button.dart';

class NotSupportedStateBottomSheet extends StatelessWidget {
  final String state;

  const NotSupportedStateBottomSheet({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return BottomSheetWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ainda não temos suporte de\n'
            'atendimento para os municípios no\n'
            'estado de $state',
            style: Tokens.typography.heading01Bold.copyWith(
              color: Tokens.colors.neutral.s900,
            ),
          ),
          SizedBox(height: Tokens.spacing.s8),
          Text(
            'Mas não se preocupe, entre em contato conosco e veja como podemos ajudar.',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutral.s600,
            ),
          ),
          SizedBox(height: Tokens.spacing.s16),
          ButtonWidget(
            text: 'Falar com a gente',
            onPressed: () {},
            icon: const Icon(Icons.open_in_new),
            variant: ButtonVariant.success,
          ),
        ],
      ),
    );
  }
}
