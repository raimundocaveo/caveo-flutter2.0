import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';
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
            color: Tokens.colors.neutral.s50,
          ),
        ),
        const Spacer(),
        Row(
          children: [
            Material(
              color: Colors.transparent,
              child: InkWell(
                splashColor: Tokens.colors.brand.s800.withValues(alpha: (0.7 * 255)),
                highlightColor: Tokens.colors.brand.s800.withValues(alpha: (0.7 * 255)),
                borderRadius: BorderRadius.circular(Tokens.spacing.s8),
                onTap: () => onTapAccountDetails(context),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      getAccountLabel(),
                      style: Tokens.typography.paragraph02Regular.copyWith(
                        color: Tokens.colors.neutral.s50,
                      ),
                    ),
                    SizedBox(width: Tokens.spacing.s4),
                    Icon(
                      Icons.arrow_forward,
                      color: Tokens.colors.neutral.s50,
                      size: Tokens.spacing.s16,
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
