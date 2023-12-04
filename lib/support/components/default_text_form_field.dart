import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../extensions/string_validations.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class DefaultTextFormField extends StatelessWidget {
  final String? initialText;
  final String hintText;
  final String? errorText;
  final String? initialValue;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormaters;
  final Function(String) onChange;
  final TextInputType? keyboardType;
  final bool fillSpace;

  const DefaultTextFormField({
    super.key,
    this.initialText,
    required this.hintText,
    required this.onChange,
    this.errorText,
    this.inputFormaters,
    this.initialValue,
    this.keyboardType,
    this.maxLength,
    this.fillSpace = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        _headerWidget,
        Text(
          hintText,
          style: AppFonts.golosTextMedium(14, AppColors.greyHight.withOpacity(0.9)),
        ),
        const SizedBox(height: 8),
        TextFormField(
          maxLength: maxLength,
          onChanged: onChange,
          initialValue: initialValue,
          inputFormatters: inputFormaters,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            errorText: errorText,
            contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28),
              borderSide: const BorderSide(color: AppColors.grey),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28),
              borderSide: const BorderSide(color: AppColors.lightGrey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28),
              borderSide: const BorderSide(color: AppColors.blueHight),
            ),
          ),
        ),
        // fillSpace ? const Spacer() : const SizedBox.shrink(),
      ],
    );
  }

  Widget get _headerWidget {
    if (initialText.isNullOrEmpty()) return const SizedBox.shrink();
    return Column(
      children: [
        Text(
          initialText ?? '',
          style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey04),
        ),
        const SizedBox(height: 36),
      ],
    );
  }
}
