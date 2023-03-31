import 'package:flutter/material.dart';

import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';

class RoundedTextInput extends StatelessWidget {
  final Widget? suffixIcon;
  final String hintText;
  final String? errorText;
  final bool? obscureText;
  final void Function(String text) onChange;

  const RoundedTextInput({
    super.key,
    this.obscureText,
    this.errorText,
    this.suffixIcon,
    required this.hintText,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    final textStyleGrey = ApplicationTypography.poppinsMedium(14, ApplicationColors.lightGrey);

    return TextField(
      onChanged: onChange,
      obscureText: obscureText ?? false,
      style: textStyleGrey,
      decoration: InputDecoration(
        hintText: hintText,
        errorText: errorText,
        suffixIcon: suffixIcon,
        hintStyle: textStyleGrey,
        errorStyle: ApplicationTypography.poppinsMedium(14, ApplicationColors.lightRed),
        labelStyle: textStyleGrey,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(color: ApplicationColors.grey.withOpacity(0.1), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: ApplicationColors.lightRed, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: ApplicationColors.lightGrey02, width: 1.5),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: ApplicationColors.lightGrey02, width: 1.5),
        ),
      ),
    );
  }
}
