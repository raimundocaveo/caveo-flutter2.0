import 'package:flutter/material.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class RowBottom extends StatelessWidget {
  final String leading;
  final String trailing;
  final String valueTrailing;
  final String valueLeading;

  const RowBottom({
    super.key,
    required this.leading,
    required this.trailing,
    required this.valueTrailing,
    required this.valueLeading,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              trailing,
              style: ApplicationTypography.segoeBold(14, ApplicationColors.white),
            ),
            const SizedBox(height: 12),
            Text(
              valueTrailing,
              style: ApplicationTypography.segoeBold(20, ApplicationColors.green),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(leading, style: ApplicationTypography.segoeBold(14, ApplicationColors.white)),
            const SizedBox(height: 12),
            Text(valueLeading, style: ApplicationTypography.segoeBold(20, ApplicationColors.green)),
          ],
        )
      ],
    );
  }
}
