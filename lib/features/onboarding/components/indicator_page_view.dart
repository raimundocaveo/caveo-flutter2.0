import 'package:flutter/material.dart';

import '../../../shared/components/page_indicator.dart';

class IndicatorPageView extends StatelessWidget {
  final int currentPage;

  const IndicatorPageView({super.key, required this.currentPage});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        PageIndicator(
          positionIndex: 0,
          currentIndex: currentPage,
        ),
        const SizedBox(width: 8),
        PageIndicator(
          positionIndex: 1,
          currentIndex: currentPage,
        ),
        const SizedBox(width: 8),
        PageIndicator(
          positionIndex: 2,
          currentIndex: currentPage,
        ),
      ],
    );
  }
}
