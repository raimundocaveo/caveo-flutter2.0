import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../design-system/tokens.dart';

class PreviousButton extends StatelessWidget {
  final VoidCallback? onTap;
  final Color? color;
  final IconData? icon;
  const PreviousButton({super.key, this.onTap, this.color, this.icon});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        icon ?? Icons.arrow_back,
        color: color ?? Tokens.colors.darkBackground.s500,
      ),
      onPressed: onTap ?? () => context.pop(),
    );
  }
}
