import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../support/utils/constants.dart';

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
        width: 20,
        height: 20,
        child: Icon(
          isHidden ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          size: 20,
          color: Colors.white,
        ),
      ),
    );
  }
}
