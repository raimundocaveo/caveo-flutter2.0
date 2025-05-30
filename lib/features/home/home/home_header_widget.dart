import 'package:flutter/material.dart';
import '../../../design-system/tokens.dart';
import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../invoice/invoice_factory.dart';
import '../../taxes/models/overdue_taxes.dart';
import '../../taxes/taxes_factory.dart';
import 'home_view.dart';
import 'widgets/header_background_widget.dart';
import 'widgets/home_account_action_widget.dart';
import 'widgets/home_account_balance_widget.dart';
import 'widgets/home_account_details_widget.dart';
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
        const Padding(
          padding: EdgeInsets.only(left: 20, right: 20, top: 20),
          child: HeaderQuickActions(),
        ),
        SizedBox(height: Tokens.spacing.s40),
        const Padding(
          padding: EdgeInsets.only(left: 20, right: 20, top: 20),
          child: HomeAccountDetailsWidget(),
        ),
        SizedBox(height: Tokens.spacing.s12),
        const Padding(
          padding: EdgeInsets.only(left: 20, right: 20),
          child: HomeAccountBalanceWidget(),
        ),
        SizedBox(height: Tokens.spacing.s40),
        Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Row(
              children: [
                Expanded(
                  child: HomeAccountActionWidget(
                    onTap: () => Navigator.of(context).pushNamed(
                      InvoiceFactory.invoiceListRoute,
                    ),
                    title: 'Ganhos do mês',
                    subtitle: widget.viewModel.issuedInvoicesLabel(),
                    amount: widget.viewModel.totalIssuedInvoices.toMoney(),
                  ),
                ),
                SizedBox(width: Tokens.spacing.s12),
                Expanded(
                  child: HomeAccountActionWidget(
                    onTap: () => Navigator.of(context).pushNamed(
                      MonthTaxesViewController.route,
                    ),
                    title: 'Reserve para tributos',
                    subtitle: widget.viewModel.pendingTaxesLabel(),
                    amount: widget.viewModel.totalPendingTaxes.toMoney(),
                  ),
                ),
              ],
            )),
        SizedBox(height: Tokens.spacing.s28),
      ],
    );
  }
}
