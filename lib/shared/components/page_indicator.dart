import 'package:flutter/material.dart';

import '../../design-system/tokens.dart';

class PageIndicator extends StatelessWidget {
  final int? positionIndex;
  final int? currentIndex;

  const PageIndicator({super.key, this.currentIndex, this.positionIndex});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 6,
      width: positionIndex == currentIndex ? 28 : 8,
      decoration: BoxDecoration(
        color: positionIndex == currentIndex
            ? Tokens.colors.lightBackground.s500
            : Tokens.colors.darkBackground.s300,
        borderRadius: BorderRadius.circular(100),
      ),
    );
  }
}
