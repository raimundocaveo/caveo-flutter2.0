import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';

class RoundedFooter extends StatefulWidget {
  const RoundedFooter(
      {super.key, required this.onButtonPressed, required this.buttonText, required this.isButtonDisabled});

  final VoidCallback onButtonPressed;
  final String buttonText;
  final bool isButtonDisabled;

  @override
  State<RoundedFooter> createState() => _RoundedFooterState();
}

class _RoundedFooterState extends State<RoundedFooter> {
  bool isButtonEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.brandWhite.s500,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 15,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      width: double.infinity,
      padding: EdgeInsets.zero,
      child: SafeArea(
        minimum: EdgeInsets.symmetric(
          horizontal: Tokens.spacing.s16,
        ).copyWith(
          top: Tokens.spacing.s16,
          bottom: Tokens.spacing.s24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ButtonWidget(
              text: widget.buttonText,
              onPressed: () {
                widget.onButtonPressed();
              },
              isDisabled: !widget.isButtonDisabled,
            ),
          ],
        ),
      ),
    );
  }
}
