import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';

class ExpiredCodeBottomsheetWidget extends StatelessWidget {
  const ExpiredCodeBottomsheetWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Tokens.colors.error.s500,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.error_outline,
              color: Tokens.colors.brandWhite.s100,
              size: 64,
            ),
          ),
          SizedBox(height: Tokens.spacing.s24),
          Text(
            'Código expirado',
            style: Tokens.typography.paragraph01Bold.copyWith(
              color: Tokens.colors.neutralDark.s900,
            ),
          ),
          SizedBox(height: Tokens.spacing.s4),
          Text(
            'O código de redefinição de senha expirou. '
            'Por favor, solicite um novo código.',
            textAlign: TextAlign.center,
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutralDark.s600,
            ),
          ),
          SizedBox(height: Tokens.spacing.s24),
          SizedBox(
            width: double.infinity,
            child: ButtonWidget(
              text: 'Voltar',
              onPressed: () {
                context.pop();
              },
            ),
          ),
        ],
      ),
    );
  }
}
