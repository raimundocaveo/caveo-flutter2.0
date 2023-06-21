import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class DefaultTextArea extends StatelessWidget {
  final String hintText;
  final String? counterText;
  final String? errorText;
  final String initialValue;
  final double radius;
  final Function(String value)? onChanged;

  const DefaultTextArea({
    super.key,
    this.radius = 8,
    this.counterText,
    this.errorText,
    required this.initialValue,
    required this.onChanged,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      minLines: 4,
      maxLines: null,
      initialValue: initialValue,
      onChanged: onChanged,
      keyboardType: TextInputType.multiline,
      style: AppFonts.golosTextMedium(14, AppColors.darkGrey01),
      decoration: InputDecoration(
        hintText: hintText,
        counterText: counterText,
        errorText: errorText,
        counterStyle: AppFonts.golosTextRegular(14, AppColors.lightGrey),
        hintStyle: AppFonts.golosTextRegular(14, AppColors.lightGrey),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.lightGrey04.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(radius),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.blueHight.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}
