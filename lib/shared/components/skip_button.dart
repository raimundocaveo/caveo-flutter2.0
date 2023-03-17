import 'package:flutter/material.dart';

import '../../support/styles/application_typography.dart';

class SkipButton extends StatelessWidget {
  final Function()? onPressed;
  final String label;

  const SkipButton({super.key, required this.onPressed, this.label = 'Pular'});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0)),
      ),
      onPressed: onPressed,
      child: Text(label, style: ApplicationTypography.poppinsMedium(16, Colors.grey)),
    );
  }
}
