import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../home_view.dart';

class HomeAccountBalanceWidget extends StatelessWidget {
  final HomeViewModelProtocol viewModel;
  const HomeAccountBalanceWidget({
    super.key,
    required this.viewModel,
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
              viewModel.isVisibleMoney ? 'R\$ ••••' : viewModel.accountBalance,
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
