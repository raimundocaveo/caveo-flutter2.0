import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';

class TabButtonWidget extends StatelessWidget {
  final String label;
  final bool isSelected;
  final IconData? icon;
  const TabButtonWidget({
    super.key,
    required this.label,
    this.isSelected = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      transformAlignment: Alignment.center,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: Tokens.spacing.s8,
        horizontal: Tokens.spacing.s16,
      ),
      decoration: BoxDecoration(
        color:
            isSelected ? Tokens.colors.darkBackground.s500 : Colors.transparent,
        borderRadius: BorderRadius.circular(Tokens.spacing.s16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: Tokens.spacing.s20,
            color: isSelected
                ? Tokens.colors.neutralLight.s500
                : Tokens.colors.neutral.s500,
          ),
          SizedBox(width: Tokens.spacing.s8),
          Text(
            label,
            style: Tokens.typography.paragraph01Medium.copyWith(
              color: isSelected
                  ? Tokens.colors.neutralLight.s500
                  : Tokens.colors.neutral.s500,
            ),
          ),
        ],
      ),
    );
  }
}
