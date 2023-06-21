// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class DefaultForm extends StatelessWidget {
  final String labelText;
  final void Function(String) onChanged;
  final String? initialValue;
  final String? errorText;
  final String? hintText;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;

  const DefaultForm({
    super.key,
    this.initialValue,
    this.errorText,
    this.hintText,
    this.keyboardType,
    this.inputFormatters,
    required this.labelText,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          labelText,
          style: AppFonts.golosTextMedium(14, AppColors.darkGrey),
        ),
        const SizedBox(height: 12),
        TextFormField(
          onChanged: onChanged,
          initialValue: initialValue,
          keyboardType: keyboardType,
          style: AppFonts.golosTextRegular(14, AppColors.darkGrey),
          inputFormatters: inputFormatters,
          decoration: InputDecoration(
            errorText: errorText,
            hintText: hintText,
            hintStyle: AppFonts.golosTextRegular(14, AppColors.lightGrey04),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(color: AppColors.lightGrey04.withOpacity(0.5)),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(color: AppColors.blueHight.withOpacity(0.5)),
            ),
          ),
        ),
      ],
    );
  }
}
