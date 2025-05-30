import 'package:flutter/material.dart';
import '../../../design-system/tokens.dart';
import 'home_view.dart';
import 'widgets/header_background_widget.dart';
import 'widgets/home_account_action_widget.dart';
import 'widgets/home_account_balance_widget.dart';
import 'widgets/home_account_details_widget.dart';
import 'widgets/home_hide_data_widget.dart';
import 'widgets/home_notifications_widget.dart';
import 'widgets/hone_quick_action_widget.dart';

class HomeHeaderWidget extends StatefulWidget {
  final HomeViewModelProtocol viewModel;
  const HomeHeaderWidget({super.key, required this.viewModel});

  @override
  State<HomeHeaderWidget> createState() => _HomeHeaderWidgetState();
}

class _HomeHeaderWidgetState extends State<HomeHeaderWidget> {
  @override
  Widget build(BuildContext context) {
    return HeaderBackgroundWidget(
      children: [
        Padding(
          padding: EdgeInsets.only(
            left: Tokens.spacing.s20,
            right: Tokens.spacing.s20,
            top: Tokens.spacing.s20,
          ),
          child: HeaderQuickActions(
            onTapMenu: widget.viewModel.didTapMenu,
            avatarLink: widget.viewModel.avatarLink,
            userName: widget.viewModel.username,
            actions: [
              HomeHideDataWidget(
                onSecretTap: widget.viewModel.didTapSecretMoney,
                isHidden: widget.viewModel.isVisibleMoney,
              ),
              HomeNotificationsWidget(
                viewModel: widget.viewModel,
              )
            ],
          ),
        ),
        SizedBox(height: Tokens.spacing.s40),
        Padding(
          padding: EdgeInsets.only(
              left: Tokens.spacing.s20,
              right: Tokens.spacing.s20,
              top: Tokens.spacing.s20),
          child: HomeAccountDetailsWidget(
            viewModel: widget.viewModel,
          ),
        ),
        SizedBox(height: Tokens.spacing.s12),
        Padding(
          padding: EdgeInsets.only(
              left: Tokens.spacing.s20, right: Tokens.spacing.s20),
          child: HomeAccountBalanceWidget(
            viewModel: widget.viewModel,
          ),
        ),
        SizedBox(height: Tokens.spacing.s40),
        Padding(
            padding: EdgeInsets.only(
                left: Tokens.spacing.s20, right: Tokens.spacing.s20),
            child: Row(
              children: [
                Expanded(
                  child: HomeAccountActionWidget(
                    onTap: () {},
                    title: 'Ganhos do mês',
                    subtitle: 'Notas fiscais emitidas',
                    amount: 'R\$ 0,00',
                  ),
                ),
                SizedBox(width: Tokens.spacing.s12),
                Expanded(
                  child: HomeAccountActionWidget(
                    onTap: () {},
                    title: 'Reserve para tributos',
                    subtitle: 'Vence em 20/Junho',
                    amount: 'R\$ 0,00',
                  ),
                ),
              ],
            )),
        SizedBox(height: Tokens.spacing.s28),
      ],
    );
  }
}
