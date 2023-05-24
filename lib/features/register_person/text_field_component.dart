import 'package:flutter/material.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';

class TextFieldComponent extends StatelessWidget {
  final String initialText;
  final String hintText;
  final String? errorText;
  final String? initialValue;
  final Function(String) onChange;

  const TextFieldComponent({
    super.key,
    required this.initialText,
    required this.hintText,
    required this.onChange,
    this.errorText,
    this.initialValue,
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
          onChanged: onChange,
          initialValue: initialValue,
          decoration: InputDecoration(
            errorText: errorText,
            hintText: 'XXX.XXX.XXX-XX',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(28)),
          ),
        ),
        const Spacer(),
      ],
    );
  }
}
