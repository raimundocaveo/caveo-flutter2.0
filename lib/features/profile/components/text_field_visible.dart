import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';

class TextFieldVisible extends StatelessWidget {
  final String title;
  final bool isVisibility;
  final String? errorText;
  final String initialTextValue;
  final TextInputType? keyboardType;
  final EdgeInsetsGeometry? padding;
  final List<TextInputFormatter>? formatter;

  final String? Function(String?)? validator;
  final void Function(String value)? onChanged;

  const TextFieldVisible({
    super.key,
    this.onChanged,
    this.validator,
    this.errorText,
    this.keyboardType,
    this.formatter,
    this.padding,
    required this.title,
    required this.initialTextValue,
    required this.isVisibility,
  });

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: isVisibility,
      child: Padding(
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 24),
        child: TextField(
          controller: TextEditingController(text: initialTextValue),
          onChanged: onChanged,
          keyboardType: keyboardType,
          inputFormatters: formatter,
          style: AppFonts.golosTextRegular(14, AppColors.darkGrey01),
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.lightGrey04.withAlpha(128)), // 0.5 * 255 = 127.5
              borderRadius: BorderRadius.circular(28),
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.blueHight.withAlpha(128)), // 0.5 * 255 = 127.5
              borderRadius: BorderRadius.circular(28),
            ),
            errorText: errorText,
            label: Text(title, style: AppFonts.golosTextRegular(14, AppColors.grey)),
            labelStyle: AppFonts.golosTextMedium(16, AppColors.lightGrey02),
          ),
        ),
      ),
    );
  }
}
