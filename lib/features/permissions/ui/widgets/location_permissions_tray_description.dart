import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';

class LocationPermissionsTrayDescription extends StatelessWidget {
  const LocationPermissionsTrayDescription({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text:
                'No seu celular, abra as Configurações e procure pelo app Caveo. Toque nele e ',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutralDark.s500,
            ),
          ),
          TextSpan(
            text:
                'ative a opção Localização. ',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutralDark.s500,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(
            text: 'Assim, o app consegue usar sua posição para funcionar do jeito certo.',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutralDark.s500,
            ),
          ),
        ],
      ),
    );
  }
}
