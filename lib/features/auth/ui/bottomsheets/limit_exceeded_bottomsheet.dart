import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';

class LimitExceededBottomsheetWidget extends StatelessWidget {
  const LimitExceededBottomsheetWidget({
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
            'Muitas tentativas realizadas',
            style: Tokens.typography.paragraph01Bold.copyWith(
              color: Tokens.colors.neutralDark.s900,
            ),
          ),
          SizedBox(height: Tokens.spacing.s4),
          Text(
            'Você tentou redefinir a senha várias vezes. '
            'Aguarde alguns minutos antes de tentar novamente.',
            textAlign: TextAlign.center,
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutralDark.s600,
            ),
          ),
          SizedBox(height: Tokens.spacing.s24),
          SizedBox(
            width: double.infinity,
            child: ButtonWidget(
              text: 'Fechar',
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
