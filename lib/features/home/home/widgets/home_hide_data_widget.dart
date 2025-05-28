import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';

class HomeHideDataWidget extends StatelessWidget {
  final VoidCallback onSecretTap;
  final bool isHidden;

  const HomeHideDataWidget({
    super.key,
    required this.onSecretTap,
    this.isHidden = false,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      padding: EdgeInsets.zero,
      onPressed: onSecretTap,
      color: Colors.white,
      icon: SizedBox(
        width: Tokens.spacing.s20,
        height: Tokens.spacing.s20,
        child: Icon(
          isHidden ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          size: Tokens.spacing.s20,
          color: Colors.white,
        ),
      ),
    );
  }
}
