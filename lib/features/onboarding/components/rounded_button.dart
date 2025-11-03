import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';

class RoundedButton extends StatelessWidget {
  final Color? color;
  final String label;
  final bool isDisabled;
  final bool isLoading;
  final VoidCallback onTap;

  const RoundedButton({
    super.key,
    this.color = ApplicationColors.blue,
    this.isLoading = false,
    required this.label,
    required this.onTap,
    required this.isDisabled,
  });

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.of(context).textScaler.scale(1.0);

    return InkWell(
      onTap: isDisabled ? null : onTap,
      child: Container(
        height: textScale > 1 ? 30 * textScale : 50,
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: isDisabled ? ApplicationColors.grey03 : color,
          borderRadius: BorderRadius.circular(32),
        ),
        child: Center(child: _textWidget()),
      ),
    );
  }

  Widget _textWidget() {
    if (isLoading) {
      return const CircularProgressIndicator(
        color: AppColors.white,
      );
    }

    return Text(
      label,
      style: AppFonts.golosTextSemiBold(
        18,
        isDisabled ? AppColors.darkGrey : AppColors.white,
      ),
    );
  }
}
