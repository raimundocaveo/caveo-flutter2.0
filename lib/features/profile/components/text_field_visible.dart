import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../support/styles/application_typography.dart';

class TextFieldVisible extends StatelessWidget {
  final String title;
  final bool isVisibility;
  final String? errorText;
  final String initialTextValue;
  final TextInputType keyboardType;

  final TextInputFormatter formatter;
  final String? Function(String?)? validator;
  final void Function(String value)? onChanged;

  const TextFieldVisible({
    super.key,
    this.onChanged,
    this.validator,
    this.errorText,
    required this.title,
    required this.formatter,
    required this.initialTextValue,
    required this.isVisibility,
    required this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: isVisibility,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: TextField(
          controller: TextEditingController(text: initialTextValue),
          onChanged: onChanged,
          keyboardType: keyboardType,
          inputFormatters: [formatter],
          style: ApplicationTypography.poppinsRegularDarkGray(16),
          decoration: InputDecoration(
            errorText: errorText,
            label: Text(title),
            labelStyle: ApplicationTypography.poppinsMediumLightGray02(16),
          ),
        ),
      ),
    );
  }
}
