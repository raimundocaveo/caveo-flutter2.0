import 'package:flutter/material.dart';

import '../../../shared/components/page_indicator.dart';

class ChartIndicator extends StatelessWidget {
  final int currentChart;

  const ChartIndicator({super.key, required this.currentChart});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        PageIndicator(
          positionIndex: 0,
          currentIndex: currentChart,
        ),
        const SizedBox(
          width: 8.0,
        ),
        PageIndicator(
          positionIndex: 1,
          currentIndex: currentChart,
        ),
      ],
    );
  }
}
