import 'package:flutter/material.dart';

import '../../../../../../../design-system/tokens.dart';

class LegalResumeTitle extends StatelessWidget {
  const LegalResumeTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Flex(
      crossAxisAlignment: CrossAxisAlignment.start,
      direction: Axis.vertical,
      children: [
        Text(
          'Aqui estão os dados para abertura da sua empresa',
          style: Tokens.typography.display01Bold.copyWith(
            color: Tokens.colors.neutralLight.s500,
          ),
        ),
        SizedBox(height: Tokens.spacing.s8),
        Text(
          'É só revisar e confirmar se está tudo certo para solicitarmos a abertura da sua empresa.',
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutralLight.s600,
          ),
        ),
      ],
    );
    ;
  }
}
