import 'package:flutter/material.dart';

import '../../../../../../../../../design-system/tokens.dart';
import '../../../../../../../../../design-system/ui/bottom_sheet.dart';
import '../../../../../../../../../design-system/ui/button.dart';

class NotSupportedCityBottomSheet extends StatelessWidget {
  final String state;

  const NotSupportedCityBottomSheet({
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
            'atendimento neste município',
            style: Tokens.typography.heading01Bold.copyWith(
              color: Tokens.colors.neutral.s900,
            ),
          ),
          SizedBox(height: Tokens.spacing.s8),
          Text.rich(
            TextSpan(
              style: Tokens.typography.paragraph01Regular.copyWith(
                color: Tokens.colors.neutral.s600,
              ),
              children: [
                const TextSpan(
                  text: 'Mas você pode selecionar a capital do seu estado,\n',
                ),
                TextSpan(
                  text: state,
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.brand.s700,
                  ),
                ),
                const TextSpan(
                  text:
                      ', e continuar com o processo de\nabertura da sua empresa.',
                ),
              ],
            ),
          ),
          SizedBox(height: Tokens.spacing.s8),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Tokens.borderRadius.r16),
              color: Tokens.colors.neutral.s100,
            ),
            padding: EdgeInsets.all(Tokens.spacing.s12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Não se preocupe, você ainda poderá atuar e emitir\n'
                  'notas fiscais em qualquer cidade do estado.',
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.neutral.s600,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: Tokens.spacing.s24),
          ButtonWidget(
            text: 'Selecionar capital do estado',
            onPressed: () {},
          ),
          SizedBox(height: Tokens.spacing.s24),
          Center(
            child: Column(
              children: [
                Text(
                  'Ainda com dúvidas de qual cidade selecionar?',
                  style: Tokens.typography.paragraph01Medium.copyWith(
                    color: Tokens.colors.neutral.s600,
                  ),
                ),
                Text(
                  'Fale conosco e veja como podemos ajudar︎',
                  style: Tokens.typography.paragraph01Medium.copyWith(
                    color: Tokens.colors.brand.s700,
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
