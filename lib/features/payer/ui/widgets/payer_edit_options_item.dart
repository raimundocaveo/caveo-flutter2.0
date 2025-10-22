import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';

class PayerEditOptionsItem extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final IconData icon;
  const PayerEditOptionsItem({
    super.key,
    required this.title,
    required this.onTap,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Tokens.spacing.s8),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: Tokens.spacing.s16),
          child: SizedBox(
            width: double.infinity,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.neutral.s800,
                    ),
                  ),
                ),
                const Spacer(),
                SizedBox(width: Tokens.spacing.s8),
                Icon(
                  icon,
                  color: Tokens.colors.neutral.s800,
                  size: Tokens.spacing.s16,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
