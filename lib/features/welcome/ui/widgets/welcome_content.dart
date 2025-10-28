import 'package:flutter/material.dart';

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
        minimum: const EdgeInsets.only(
          top: 16,
          left: 16,
          right: 16,
          bottom: 48,
        ),
        child: Column(
          children: [
            Expanded(child: carousel),
            pageIndicators,
            const SizedBox(height: 16),
            button,
          ],
        ),
      ),
    );
  }
}
