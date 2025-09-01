import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';
import '../../domain/models/permission_model.dart';

class PermissionCard extends StatelessWidget {
  final PermissionModel permission;
  final bool isNext;

  const PermissionCard({super.key, required this.permission, required this.isNext});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Tokens.colors.darkBackground.s500,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(Icons.security, color: Tokens.colors.neutralDark.s500),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(permission.title, style: Theme.of(context).textTheme.titleMedium),
              Text(permission.description, style: Theme.of(context).textTheme.bodyMedium),
            ]),
          ),
          if (isNext) const Chip(label: Text('Next')),
        ],
      ),
    );
  }
}
