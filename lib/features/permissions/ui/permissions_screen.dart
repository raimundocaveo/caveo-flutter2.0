import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/gradient_background/header_backgroud.dart';
import '../../../design-system/ui/switch_activator/switch_activator.dart';
import '../../../support/components/gradient_text.dart';

class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({super.key, this.actions});

  final Widget? actions;

  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderBackground(
              titleWidget: const PermissionTitle(),
              backgroundColor: Tokens.colors.darkBackground.s500,
              titleColor: Tokens.colors.neutralLight.s500,
              descriptionColor: Tokens.colors.neutralLight.s600,
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: Tokens.spacing.s20,
                vertical: Tokens.spacing.s32,
              ),
              decoration: BoxDecoration(
                color: Tokens.colors.neutralLight.s500,
              ),
              child: Column(
                children: [
                  Text(
                    'Ative as permissões abaixo para continuar usando o app Caveo.',
                    style: Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.neutralDark.s500,
                    ),
                  ),
                  SizedBox(height: Tokens.spacing.s16),
                  const SwitchActivator(title: 'Localização'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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
