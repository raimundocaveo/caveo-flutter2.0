import 'package:flutter/material.dart';

import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';

class HeaderBalance extends StatelessWidget {
  final String title;
  final bool isLoading;
  final bool isVisible;
  final String balance;
  final VoidCallback onTap;

  const HeaderBalance({
    super.key,
    required this.title,
    required this.isLoading,
    required this.balance,
    required this.onTap,
    required this.isVisible,
  });

  IconData get _selectIconBalance {
    if (isVisible) return Icons.remove_red_eye_sharp;
    return Icons.visibility_off_rounded;
  }

  String get _balance {
    if (isVisible) return balance;
    return '*******';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 60),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: ApplicationTypography.poppinsSemiBold(28, ApplicationColors.white),
            ).placeholder(isLoading: isLoading),
          ],
        ),
        const SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _balance,
              style: ApplicationTypography.segoeBold(36, ApplicationColors.lightGreen),
            ),
            const SizedBox(width: 12),
            InkWell(
              onTap: onTap,
              child: Icon(_selectIconBalance, color: ApplicationColors.white).placeholder(isLoading: isLoading),
            ),
          ],
        ).placeholder(isLoading: isLoading),
      ],
    );
  }
}
