import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/alert/alert.dart';

class HomeCardWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imageUrl;
  final VoidCallback onTap;
  const HomeCardWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Tokens.spacing.s12),
      ),
      child: Alert(
        backgroundColor: Tokens.colors.neutral.s100,
        onTap: onTap,
        padding: EdgeInsets.zero,
        type: AlertType.success,
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: Tokens.spacing.s20,
                  horizontal: Tokens.spacing.s16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: Tokens.typography.paragraph01Medium.copyWith(
                            color: Tokens.colors.neutralDark.s600,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: Tokens.spacing.s8),
                        Text(
                          subtitle,
                          softWrap: true,
                          overflow: TextOverflow.visible,
                          style: Tokens.typography.paragraph02Medium.copyWith(
                            color: Tokens.colors.neutralDark.s400,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          'Acessar',
                          style: Tokens.typography.paragraph02Medium.copyWith(
                            color: Tokens.colors.neutralDark.s500,
                          ),
                        ),
                        SizedBox(width: Tokens.spacing.s12),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: Tokens.spacing.s16,
                          color: Tokens.colors.neutralDark.s500,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // imagem com largura fixa
            ClipRRect(
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(Tokens.spacing.s12),
                bottomRight: Radius.circular(Tokens.spacing.s12),
              ),
              child: Image.asset(
                imageUrl,
                width: 100,
                height: 146,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
