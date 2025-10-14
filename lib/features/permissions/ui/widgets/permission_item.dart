import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/switch_activator/switch_activator.dart';
import 'permissions_description.dart';

class PermissionItem extends StatelessWidget {
  const PermissionItem({
    super.key,
    required this.title,
    required this.description,
    required this.value,
    required this.onTap,
    required this.onChanged,
  });

  final String title;
  final String description;
  final bool value;
  final VoidCallback onTap;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Tokens.colors.lightBackground.s500,
            borderRadius: BorderRadius.circular(Tokens.borderRadius.r8),
          ),
          child: SwitchActivator(
            title: title,
            onTap: onTap,
            value: value,
            onChanged: onChanged,
          ),
        ),
        SizedBox(height: Tokens.spacing.s12),
        PermissionsDescription(
          description: description,
          onLinkTap: onTap,
        ),
      ],
    );
  }
}
