import 'package:flutter/material.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/application_colors.dart';

class DotsSeparator extends StatelessWidget {
  final double? height;

  const DotsSeparator({super.key, this.height});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final boxWidth = constraints.constrainWidth();
        const dashWidth = 5.0;
        final dashHeight = height;
        final dashCount = (boxWidth / (2 * dashWidth)).floor();
        return Stack(
          alignment: Alignment.center,
          children: [
            Flex(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              direction: Axis.horizontal,
              children: List.generate(dashCount, (_) {
                return SizedBox(
                  width: dashWidth,
                  height: dashHeight,
                  child: const DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.lightGrey80,
                    ),
                  ),
                );
              }),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 12,
                  height: 20,
                  decoration: const BoxDecoration(
                    color: ApplicationColors.backgroundAppBarDefault,
                    borderRadius: BorderRadius.only(bottomRight: Radius.circular(100), topRight: Radius.circular(100)),
                  ),
                ),
                Container(
                  width: 12,
                  height: 20,
                  decoration: const BoxDecoration(
                    color: ApplicationColors.backgroundAppBarDefault,
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(100), topLeft: Radius.circular(100)),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
