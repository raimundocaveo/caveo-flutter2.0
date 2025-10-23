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
  final Widget description;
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
        description,
        SizedBox(height: Tokens.spacing.s20),
        ButtonWidget(
          text: 'Acessar configurações',
          onPressed: onButtonPressed,
        ),
      ],
    );
  }
}
