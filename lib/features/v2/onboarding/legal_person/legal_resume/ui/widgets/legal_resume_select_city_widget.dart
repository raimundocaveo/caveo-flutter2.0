import 'package:flutter/material.dart';

import '../../../../../../../design-system/tokens.dart';

class LegalResumeSelectCityWidget extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const LegalResumeSelectCityWidget({
    super.key,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: Tokens.colors.brand.s100,
      highlightColor: Colors.transparent,
      borderRadius: BorderRadius.circular(Tokens.spacing.s16),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: Tokens.spacing.s16,
          horizontal: Tokens.spacing.s16,
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Tokens.colors.neutralDark.s500,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.location_on_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),
            SizedBox(width: Tokens.spacing.s16),
            Expanded(
              child: Text(
                title,
                style: Tokens.typography.heading02Medium.copyWith(
                  color: Tokens.colors.neutralDark.s500,
                ),
              ),
            ),
            GestureDetector(
              onTap: onTap,
              child: Text(
                'Alterar',
                style: Tokens.typography.paragraph01Medium.copyWith(
                  color: Tokens.colors.brandGreen.s600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
