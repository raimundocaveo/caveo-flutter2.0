import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';

class PayerContainerItem extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final VoidCallback? onTap;
  const PayerContainerItem({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ListTile(
        leading: Icon(
          icon,
          color: Tokens.colors.neutralDark.s600,
          size: Tokens.spacing.s20,
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Tokens.typography.paragraph02Regular.copyWith(
                color: Tokens.colors.neutralDark.s600,
              ),
            ),
            SizedBox(height: Tokens.spacing.s8),
            Text(
              description,
              style: Tokens.typography.paragraph01Medium.copyWith(
                color: Tokens.colors.neutralDark.s500,
              ),
            ),
          ],
        ),
        trailing: Visibility(
          visible: onTap != null,
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: Tokens.spacing.s8,
            ),
            child: Padding(
              padding: EdgeInsets.only(
                top: Tokens.spacing.s4,
                bottom: Tokens.spacing.s4,
              ),
              child: Text(
                'Alterar',
                style: Tokens.typography.paragraph01Medium.copyWith(
                  color: Tokens.colors.brandGreen.s700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
