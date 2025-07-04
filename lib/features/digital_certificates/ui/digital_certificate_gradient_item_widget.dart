import 'package:flutter/material.dart';

import '../../../../../../../design-system/tokens.dart';

class DigitalCertificateGradientItemWidget extends StatelessWidget {
  final String titleText;
  final String descriptionText;

  const DigitalCertificateGradientItemWidget({
    super.key,
    required this.titleText,
    required this.descriptionText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.lightBackground.s500,
        borderRadius: BorderRadius.circular(Tokens.borderRadius.r8),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 3,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(Tokens.borderRadius.r8),
                  bottomLeft: Radius.circular(Tokens.borderRadius.r8),
                ),
                gradient: LinearGradient(
                  colors: [
                    Tokens.colors.brandGreen.s500,
                    Tokens.colors.digitalBlue.s500,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: Tokens.spacing.s12,
                  horizontal: Tokens.spacing.s16,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            titleText,
                            style: Tokens.typography.paragraph02Regular.copyWith(
                              color: Tokens.colors.neutralDark.s500,
                            ),
                          ),
                          SizedBox(height: Tokens.spacing.s4),
                          Text(
                            descriptionText,
                            style: Tokens.typography.paragraph01Medium.copyWith(
                              color: Tokens.colors.neutralDark.s500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
