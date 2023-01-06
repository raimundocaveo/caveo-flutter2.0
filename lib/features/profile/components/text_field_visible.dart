import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../support/styles/application_typography.dart';

class TextFieldVisible extends StatelessWidget {
  final bool visible;
  final String title;
  final String? errorText;
  final VoidCallback onPressed;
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
    required this.visible,
    required this.onPressed,
    required this.formatter,
    required this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: visible,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: TextField(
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
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: IconButton(
                onPressed: onPressed,
                icon: const Icon(Icons.check),
              ),
            )
          ],
        ),
      ),
    );
  }
}
