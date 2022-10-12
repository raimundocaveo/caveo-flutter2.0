import 'package:flutter/material.dart';

class PageIndicator extends StatelessWidget {
  final int? positionIndex;
  final int? currentIndex;

  const PageIndicator({super.key, this.currentIndex, this.positionIndex});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 8,
      width: positionIndex == currentIndex ? 24 : 8,
      decoration: BoxDecoration(
        color: positionIndex == currentIndex ? Theme.of(context).primaryColor : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(100),
      ),
    );
  }
}
