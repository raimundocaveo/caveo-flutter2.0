import 'package:flutter/material.dart';

import '../../support/styles/application_colors.dart';

class PageIndicator extends StatelessWidget {
  final int? positionIndex;
  final int? currentIndex;

  const PageIndicator({super.key, this.currentIndex, this.positionIndex});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 6,
      width: positionIndex == currentIndex ? 25 : 8,
      decoration: BoxDecoration(
        color: positionIndex == currentIndex ? ApplicationColors.lightGrey02 : ApplicationColors.lightGrey80,
        borderRadius: BorderRadius.circular(100),
      ),
    );
  }
}
