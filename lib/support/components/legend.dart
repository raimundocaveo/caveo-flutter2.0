import 'package:flutter/material.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class Legend extends StatelessWidget {
  final Color color;
  final String label;
  final Function()? onTap;

  const Legend({
    super.key,
    required this.color,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Row(
        children: [
          const SizedBox(width: 8),
          Container(
            width: 15,
            height: 15,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              color: color,
            ),
          ),
          const SizedBox(width: 8),
          Text(label, style: ApplicationTypography.poppinsMedium(13, ApplicationColors.grey))
        ],
      ),
    );
  }
}
