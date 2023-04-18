import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../support/utils/constants.dart';

class PreviousButton extends StatelessWidget {
  const PreviousButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: SvgPicture.asset(Constants.icAngleLeftPath),
    );
  }
}
