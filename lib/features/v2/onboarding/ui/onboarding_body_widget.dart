import 'package:flutter/material.dart';

class OnboardingBodyWidget extends StatelessWidget {
  final List<Widget> content;
  const OnboardingBodyWidget({
    super.key,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 48),
      child: SafeArea(
          child: Column(
        children: [
          const SizedBox(height: 16),
          ...content,
        ],
      )),
    );
  }
}
