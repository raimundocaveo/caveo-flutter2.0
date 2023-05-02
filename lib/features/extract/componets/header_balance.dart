import 'package:flutter/material.dart';

import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';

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
    return isVisible ? Icons.remove_red_eye_sharp : Icons.visibility_off_rounded;
  }

  String get _balance {
    return isVisible ? balance : '*******';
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
              style: AppFonts.golosTextSemiBold(28, AppColors.white),
            ).placeholder(isLoading: isLoading),
          ],
        ),
        const SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _balance,
              style: AppFonts.golosTextBold(36, AppColors.lightGreen),
            ),
            const SizedBox(width: 12),
            InkWell(
              onTap: onTap,
              child: Icon(_selectIconBalance, color: AppColors.white).placeholder(isLoading: isLoading),
            ),
          ],
        ).placeholder(isLoading: isLoading),
      ],
    );
  }
}
