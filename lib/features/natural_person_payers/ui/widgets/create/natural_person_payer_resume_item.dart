import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';

class NaturalPersonPayerResumeItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const NaturalPersonPayerResumeItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: Tokens.spacing.s24,
              color: Tokens.colors.brand.s700,
            ),
          ],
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
                softWrap: true,
              ),
              SizedBox(height: Tokens.spacing.s4),
              Text(
                subtitle,
                style: Tokens.typography.paragraph02Regular.copyWith(
                  color: Tokens.colors.neutralDark.s400,
                ),
                softWrap: true,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
