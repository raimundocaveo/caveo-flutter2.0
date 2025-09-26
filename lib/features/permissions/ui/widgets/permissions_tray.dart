import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../design-system/ui/tray/tray_widget.dart';

class PermissionsTray extends StatelessWidget {
  const PermissionsTray({
    super.key,
    required this.title,
    required this.description,
    required this.onButtonPressed,
  });

  final String title;
  final String description;
  final VoidCallback onButtonPressed;

  @override
  Widget build(BuildContext context) {
    return TrayWidget(
      minHeight: 0.8,
      children: [
        Text(
          title,
          style: Tokens.typography.heading01Bold.copyWith(
            color: Tokens.colors.neutralDark.s600,
          ),
        ),
        SizedBox(height: Tokens.spacing.s12),
        Text(
          description,
            style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutralDark.s500,
          ),
        ),
        SizedBox(height: Tokens.spacing.s20),
        ButtonWidget(
          text: 'Acessar configurações',
          onPressed: onButtonPressed,
        ),
      ],
    );
  }
}
