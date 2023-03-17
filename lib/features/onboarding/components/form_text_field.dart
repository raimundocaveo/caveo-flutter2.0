import 'package:flutter/material.dart';

import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';

class FormTextField extends StatelessWidget {
  final String? errorText;
  final String? hintText;
  final bool? obscureText;
  final TextInputType? input;
  final TextEditingController controller;
  final void Function(String text) onChange;

  const FormTextField({
    super.key,
    this.input,
    this.hintText,
    this.errorText,
    this.obscureText,
    required this.onChange,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChange,
      keyboardType: input,
      controller: controller,
      obscureText: obscureText ?? false,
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
        hintStyle: ApplicationTypography.poppinsMedium(14, ApplicationColors.lightGrey),
        errorStyle: ApplicationTypography.poppinsMedium(14, ApplicationColors.lightRed),
        errorText: errorText,
      ),
    );
  }
}
