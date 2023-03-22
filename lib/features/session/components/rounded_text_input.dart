import 'package:flutter/material.dart';

import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';

class RoundedTextInput extends StatelessWidget {
  final Widget? suffixIcon;
  final String hintText;
  final String? errorText;
  final bool? obscureText;
  final VoidCallback onPressedIcon;
  final void Function(String value) onChange;

  const RoundedTextInput({
    super.key,
    this.obscureText,
    this.errorText,
    this.suffixIcon,
    required this.hintText,
    required this.onChange,
    required this.onPressedIcon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TextField(
        onChanged: onChange,
        obscureText: obscureText ?? false,
        style: ApplicationTypography.poppinsMedium(
          14,
          ApplicationColors.grey,
        ),
        decoration: InputDecoration(
          hintStyle: ApplicationTypography.poppinsMedium(14, ApplicationColors.lightGrey),
          errorStyle: ApplicationTypography.poppinsMedium(14, ApplicationColors.lightRed),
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
          hintText: hintText,
          labelStyle: ApplicationTypography.poppinsMedium(
            14,
            ApplicationColors.lightGrey,
          ),
          errorText: errorText,
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }
}
