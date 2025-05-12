import 'package:flutter/material.dart';

import '../../../../../../../../../design-system/tokens.dart';

class CitiesListViewItem extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const CitiesListViewItem({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: Tokens.spacing.s16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title),
            if (isSelected)
              Icon(
                Icons.check,
                color: Tokens.colors.brand.s800,
                size: 16,
              )
            else
              const SizedBox(width: 16, height: 16), // Same size as the icon
          ],
        ),
      ),
    );
  }
}
