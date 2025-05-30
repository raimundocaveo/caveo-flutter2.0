import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';

class HomeAccountActionWidget extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final String subtitle;
  final String amount;

  const HomeAccountActionWidget({
    super.key,
    required this.onTap,
    required this.title,
    required this.subtitle,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(Tokens.spacing.s12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Tokens.spacing.s12),
        child: Ink(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF002557), Color(0xFF002557)],
            ),
            borderRadius: BorderRadius.circular(Tokens.spacing.s12),
          ),
          padding: EdgeInsets.symmetric(
              horizontal: Tokens.spacing.s12, vertical: Tokens.spacing.s20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Tokens.typography.paragraph02Regular.copyWith(
                  color: Colors.white,
                ),
              ),
              SizedBox(height: Tokens.spacing.s12),
              Text(
                amount,
                style: Tokens.typography.heading01Bold.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: Tokens.spacing.s28),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                softWrap: false,
                style: Tokens.typography.paragraph03Regular.copyWith(
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
