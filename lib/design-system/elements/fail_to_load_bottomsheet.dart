import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../design-system/tokens.dart';
import '../ui/button.dart';

class FailToLoadBottomsheetWidget extends StatelessWidget {
  const FailToLoadBottomsheetWidget({
    super.key,
    required this.onTapTryAgain,
  });

  final VoidCallback onTapTryAgain;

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
              Icons.close,
              color: Tokens.colors.brandWhite.s100,
              size: 64,
            ),
          ),
          SizedBox(height: Tokens.spacing.s24),
          Text(
            'Erro ao carregar as informações',
            style: Tokens.typography.paragraph01Medium.copyWith(
              color: Tokens.colors.neutralDark.s900,
            ),
          ),
          SizedBox(height: Tokens.spacing.s4),
          Text(
            'Por favor, tente novamente.',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutralDark.s600,
            ),
          ),
          SizedBox(height: Tokens.spacing.s24),
          SizedBox(
            width: double.infinity,
            child: ButtonWidget(
              text: 'Tentar novamente',
              onPressed: () {
                context.pop();
                onTapTryAgain();
              },
            ),
          ),
        ],
      ),
    );
  }
}
