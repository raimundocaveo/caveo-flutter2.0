import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';

class ActivityPermissionsTrayDescription extends StatelessWidget {
  const ActivityPermissionsTrayDescription({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text:
                'Abra as confirgurações, procure o app Caveo e ative a opção ',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutralDark.s500,
            ),
          ),
          TextSpan(
            text: 'Acompanhamento de Atividade. ',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutralDark.s500,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(
            text: 'Dessa forma, o aplicativo pode acompanhar suas atividades e entregar a experiência completa.',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutralDark.s500,
            ),
          ),
        ],
      ),
    );
  }
}
