import 'package:flutter/material.dart';

class Legend extends StatelessWidget {
  final Color color;
  const Legend({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 15,
      width: 15,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: color,
      ),
    );
  }
}
