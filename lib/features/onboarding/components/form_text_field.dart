import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/localize.dart';

class FormTextField extends StatelessWidget {
  final String? errorText;
  final String? hintText;
  final bool? obscureText;
  final TextInputType? input;
  final TextEditingController? controller;
  final void Function(String text) onChange;
  final List<TextInputFormatter>? inputFormatters;

  const FormTextField({
    super.key,
    this.input,
    this.hintText,
    this.errorText,
    this.obscureText,
    this.inputFormatters,
    this.controller,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChange,
      keyboardType: input,
      controller: controller,
      obscureText: obscureText ?? false,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: ApplicationColors.lightGrey80, width: 1.5),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: ApplicationColors.lightRed, width: 1.5),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: ApplicationColors.blue, width: 1.5),
        ),
        hintText: hintText ?? Localize.instance.l10n.informHereInputHint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
        hintStyle: AppFonts.golosTextMedium(14, AppColors.lightGrey),
        errorStyle: AppFonts.golosTextMedium(14, AppColors.lightRed),
        errorText: errorText,
      ),
    );
  }
}
