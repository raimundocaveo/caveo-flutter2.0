import 'package:flutter/material.dart';
import '../../../design-system/tokens.dart';
import '../../../design-system/ui/alert/alert.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../banking/banking_factory.dart';
import '../../invoice/invoice_factory.dart';
import 'domain/home_alerts.dart';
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
    return Container(
      decoration: BoxDecoration(color: Tokens.colors.darkBackground.s500),
      child: HeaderBackgroundWidget(
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: Tokens.spacing.s20,
              right: Tokens.spacing.s20,
              top: Tokens.spacing.s16,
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
          Container(
            margin: EdgeInsets.only(
              top: Tokens.spacing.s16,
            ),
            child: ValueListenableBuilder(
              valueListenable: widget.viewModel.sortedHomeAlerts,
              builder: (context, alerts, child) {
                return _renderAlert(alerts.alerts);
              },
            ),
          ),
          SizedBox(height: Tokens.spacing.s32),
          Padding(
            padding: EdgeInsets.only(
                left: Tokens.spacing.s20, right: Tokens.spacing.s20),
            child: widget.viewModel.userHasActiveBankingAccount
                ? HomeAccountDetailsWidget(
                    viewModel: widget.viewModel,
                  )
                : const SizedBox.shrink(),
          ),
          widget.viewModel.userHasActiveBankingAccount
              ? SizedBox(height: Tokens.spacing.s12)
              : const SizedBox.shrink(),
          Padding(
            padding: EdgeInsets.only(
                left: Tokens.spacing.s20, right: Tokens.spacing.s20),
            child: widget.viewModel.userHasActiveBankingAccount
                ? HomeAccountBalanceWidget(
                    viewModel: widget.viewModel,
                  )
                : const SizedBox(),
          ),
          widget.viewModel.userHasActiveBankingAccount
              ? SizedBox(height: Tokens.spacing.s40)
              : const SizedBox.shrink(),
          Padding(
            padding: EdgeInsets.only(
                left: Tokens.spacing.s20, right: Tokens.spacing.s20),
            child: Row(
              children: [
                Expanded(
                  child: HomeAccountActionWidget(
                    onTap: () => Navigator.of(context).pushNamed(
                      InvoiceFactory.invoiceListRoute,
                    ),
                    title: 'Ganhos do mês',
                    subtitle: widget.viewModel.issuedInvoicesLabel(),
                    amount: widget.viewModel.isVisibleMoney
                        ? 'R\$ ••••'
                        : widget.viewModel.totalIssuedInvoices.toMoney(),
                  ),
                ),
                SizedBox(width: Tokens.spacing.s12),
                Expanded(
                  child: HomeAccountActionWidget(
                    onTap: () => Navigator.of(context).pushNamed(
                      BankingFactory.listTaxesRoute,
                    ),
                    title: 'Tributos previstos',
                    subtitle: widget.viewModel.pendingTaxesLabel(),
                    amount: widget.viewModel.isVisibleMoney
                        ? 'R\$ ••••'
                        : widget.viewModel.totalPendingTaxes.toMoney(),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: Tokens.spacing.s28),
        ],
      ),
    );
  }

  SingleChildRenderObjectWidget _renderAlert(List<HomeAlerts> alerts) {
    if (alerts.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
      child: Alert(
        onTap: alerts.first.onTap,
        type: alerts.first.alertType,
        body: Text(
          alerts.first.message,
          style: Tokens.typography.paragraph01Regular.copyWith(
            color: Tokens.colors.neutral.s50,
          ),
        ),
        isDarkMode: true,
      ),
    );
  }
}
