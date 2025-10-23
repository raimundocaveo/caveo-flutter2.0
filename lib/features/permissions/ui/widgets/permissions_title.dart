import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../support/components/gradient_text.dart';

class PermissionTitle extends StatelessWidget {
  const PermissionTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            GradientText(
              'Ative as permissões ',
              gradient: LinearGradient(colors: [
                Tokens.colors.brandGreen.s500,
                Tokens.colors.digitalBlue.s500
              ]),
              style: Tokens.typography.display01SemiBold.copyWith(
                color: Tokens.colors.neutralLight.s500,
              ),
            ),
            Text('para',
                style: Tokens.typography.display01SemiBold.copyWith(
                  color: Tokens.colors.neutralLight.s500,
                )),
          ],
        ),
        Text('continuar usando a Caveo',
            style: Tokens.typography.display01SemiBold.copyWith(
              color: Tokens.colors.neutralLight.s500,
            )),
      ],
    );
  }
}
