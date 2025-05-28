import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../support/utils/mobile_router.dart';
import '../../../banking/banking_factory.dart';
import '../home_view.dart';

class HomeAccountDetailsWidget extends StatelessWidget {
  final HomeViewModelProtocol viewModel;
  const HomeAccountDetailsWidget({
    super.key,
    required this.viewModel,
  });

  String getAccountLabel() =>
      viewModel.userHasActiveBankingAccount ? 'Ver extrato' : 'Abrir conta PJ';

  void onTapAccountDetails(BuildContext context) {
    final screen = viewModel.userHasActiveBankingAccount
        ? BankingFactory.statementsRoute
        : BankingFactory.onboardingBankingRoute;

    Navigator.of(context).pushNamed(screen);
  }

  @override
  Widget build(BuildContext context) {
    return Flex(
      direction: Axis.horizontal,
      children: [
        Text(
          'Saldo em conta',
          style: Tokens.typography.heading02Regular.copyWith(
            color: Colors.white,
          ),
        ),
        const Spacer(),
        Row(
          children: [
            Material(
              color: Colors.transparent,
              child: InkWell(
                splashColor: Tokens.colors.brand.s800.withOpacity(0.7),
                highlightColor: Tokens.colors.brand.s800.withOpacity(0.7),
                borderRadius: BorderRadius.circular(Tokens.spacing.s8),
                onTap: () => onTapAccountDetails(context),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      getAccountLabel(),
                      style: Tokens.typography.paragraph02Regular.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.arrow_forward, // substitua pelo ícone desejado
                      color: Colors.white,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
