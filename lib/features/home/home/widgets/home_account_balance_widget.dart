import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';

class HomeAccountBalanceWidget extends StatelessWidget {
  const HomeAccountBalanceWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flex(
          direction: Axis.horizontal,
          children: [
            Text(
              'R\$',
              style: Tokens.typography.heading01Bold.copyWith(
                color: Colors.white,
              ),
            ),
            SizedBox(width: Tokens.spacing.s4),
            Text(
              '12121',
              style: Tokens.typography.heading01Bold.copyWith(
                color: Colors.white,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
