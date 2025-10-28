import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';

class WelcomeContent extends StatelessWidget {
  final Widget carousel;
  final Widget pageIndicators;
  final Widget button;

  const WelcomeContent(
      {super.key,
      required this.carousel,
      required this.pageIndicators,
      required this.button});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: SafeArea(
        maintainBottomViewPadding: true,
        minimum: EdgeInsets.only(
          top: Tokens.spacing.s16,
          left: Tokens.spacing.s16,
          right: Tokens.spacing.s16,
          bottom: Tokens.spacing.s48,
        ),
        child: Column(
          children: [
            Expanded(child: carousel),
            pageIndicators,
            SizedBox(height: Tokens.spacing.s16),
            button,
          ],
        ),
      ),
    );
  }
}
