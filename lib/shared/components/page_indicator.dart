import 'package:flutter/material.dart';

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
        color: positionIndex == currentIndex ? Colors.grey : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(100),
      ),
    );
  }
}
