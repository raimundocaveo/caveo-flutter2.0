import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class TermsCheckboxV2 extends StatelessWidget {
  final bool checkValue;
  final String title;
  final String subtitle;
  final void Function(bool? state)? onChange;
  final VoidCallback? onLinkTap; // Callback for opening the modal

  const TermsCheckboxV2({
    Key? key,
    this.onChange,
    this.checkValue = false,
    required this.title,
    required this.subtitle,
    this.onLinkTap, // Receive modal function
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: checkValue,
          onChanged: onChange,
          side: const BorderSide(color: Colors.blue),
          activeColor: Colors.blue,
        ),
        Expanded(
          child: GestureDetector(
            onTap: () => _openTermOfUser(context), // Call the modal function
            child: RichText(
              text: TextSpan(
                style: AppFonts.golosTextRegular(14, AppColors.black),
                children: [
                  TextSpan(text: title),
                  TextSpan(
                    text: subtitle,
                    style: AppFonts.golosTextMedium(14, AppColors.checkboxBlue),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _openTermOfUser(BuildContext context) {
    onLinkTap?.call();
  }
}
