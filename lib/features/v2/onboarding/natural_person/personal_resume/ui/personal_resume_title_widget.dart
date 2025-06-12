import 'package:flutter/material.dart';

import '../../../../../../design-system/tokens.dart';

class PersonResumeTitle extends StatelessWidget {
  const PersonResumeTitle({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Flex(
        crossAxisAlignment: CrossAxisAlignment.start,
        direction: Axis.vertical,
        children: [
          Text(
            'Aqui estão seus dados pessoais',
            style: Tokens.typography.display01Bold.copyWith(
              color: Tokens.colors.neutralLight.s500,
            ),
          ),
          SizedBox(height: Tokens.spacing.s8),
          Text(
            'Verifique se suas informações estão certas. Informe também as que estão faltando.',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutralLight.s600,
            ),
          ),
        ],
      ),
    );
  }
}
