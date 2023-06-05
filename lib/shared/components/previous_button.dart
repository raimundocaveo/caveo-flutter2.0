import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../support/utils/constants.dart';

class PreviousButton extends StatelessWidget {
  final VoidCallback? onTap;
  const PreviousButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Navigator.pop(context),
      child: SvgPicture.asset(Constants.icAngleLeftPath),
    );
  }
}
