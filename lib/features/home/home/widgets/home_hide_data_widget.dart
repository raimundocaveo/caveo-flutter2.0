import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../support/utils/constants.dart';

class HomeHideDataWidget extends StatelessWidget {
  const HomeHideDataWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      padding: EdgeInsets.zero,
      onPressed: () {},
      color: Colors.white,
      icon: SvgPicture.asset(
        Constants.icOpenEyePath,
        height: 20,
      ),
    );
  }
}
