import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';

class LocationCheckboxWidget extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final IconData icon;

  const LocationCheckboxWidget({
    super.key,
    required this.title,
    this.subtitle,
    required this.onTap,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: Tokens.colors.lightBackground.s600,
        ),
        borderRadius: BorderRadius.circular(Tokens.spacing.s8),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(Tokens.spacing.s8),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(Tokens.spacing.s8),
          child: Row(children: [
            Container(
              decoration: BoxDecoration(
                color: Tokens.colors.brand.s50,
                borderRadius: BorderRadius.circular(Tokens.spacing.s8),
              ),
              child: Padding(
                padding: EdgeInsets.all(Tokens.spacing.s8),
                child: Icon(
                  icon,
                  color: Tokens.colors.darkBackground.s500,
                ),
              ),
            ),
            SizedBox(width: Tokens.spacing.s12),
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Tokens.typography.paragraph01Medium.copyWith(
                    color: Tokens.colors.neutralDark.s700,
                  ),
                ),
                if (subtitle != null) ...[
                  SizedBox(height: Tokens.spacing.s4),
                  Text(
                    subtitle!,
                    style: Tokens.typography.paragraph02Medium.copyWith(
                      color: Tokens.colors.brand.s500,
                    ),
                  ),
                ],
              ],
            )),
            SizedBox(width: Tokens.spacing.s8),
            Text(
              'Alterar',
              style: Tokens.typography.paragraph01Medium.copyWith(
                color: Tokens.colors.brandGreen.s700,
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
