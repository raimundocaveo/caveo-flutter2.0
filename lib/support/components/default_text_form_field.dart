import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class DefaultTextFormField extends StatelessWidget {
  final String initialText;
  final String hintText;
  final String? errorText;
  final String? initialValue;
  final int? maxLenght;
  final List<TextInputFormatter>? inputFormaters;
  final Function(String) onChange;
  final TextInputType? keyboardType;
  const DefaultTextFormField({
    super.key,
    required this.initialText,
    required this.hintText,
    required this.onChange,
    this.errorText,
    this.inputFormaters,
    this.initialValue,
    this.keyboardType,
    this.maxLenght,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 20),
        Text(
          initialText,
          style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey04),
        ),
        const SizedBox(height: 36),
        Text(
          hintText,
          style: AppFonts.golosTextMedium(14, AppColors.greyHight.withOpacity(0.9)),
        ),
        const SizedBox(height: 8),
        TextFormField(
          maxLength: maxLenght,
          onChanged: onChange,
          initialValue: initialValue,
          inputFormatters: inputFormaters,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            errorText: errorText,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28),
              borderSide: const BorderSide(color: AppColors.blue),
            ),
          ),
        ),
        const Spacer(),
      ],
    );
  }
}
